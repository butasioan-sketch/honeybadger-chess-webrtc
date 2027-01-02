// Update-Prüfung der Android-APK: Versionsvergleich, Fehlerfälle,
// „Später“-Logik und der Hinweis selbst. Alles mit Fake-HTTP-Client.
import 'dart:async';
import 'dart:convert';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:honey_badger_chess/l10n/l10n.dart';
import 'package:honey_badger_chess/update/update_hinweis.dart';
import 'package:honey_badger_chess/update/update_pruefung.dart';

const _apk = 'https://github.com/x/y/releases/download/v1/HoneyBadgerChess.apk';
const _apk32 =
    'https://github.com/x/y/releases/download/v1/HoneyBadgerChess-32bit.apk';

String _json({int build = 5, String version = '1.0.0-beta'}) => jsonEncode({
  'version': version,
  'build': build,
  'apk': _apk,
  'apk_abi': {'1': _apk32},
  'sha256': 'abc',
  'hinweis_de': 'Neue Figuren.',
});

UpdatePruefer _pruefer({
  required http.Client client,
  int versionCode = 2004,
  DateTime Function()? uhr,
  Duration zeitlimit = const Duration(seconds: 5),
}) => UpdatePruefer(
  client: client,
  versionCode: () async => versionCode,
  uhr: uhr,
  zeitlimit: zeitlimit,
);

MockClient _antwort(String body, {int status = 200, List<Uri>? log}) =>
    MockClient((req) async {
      log?.add(req.url);
      return http.Response.bytes(utf8.encode(body), status);
    });

void main() {
  group('ApkVersion.ausJson', () {
    test('liest alle Felder', () {
      final v = ApkVersion.ausJson(_json())!;
      expect(v.version, '1.0.0-beta');
      expect(v.build, 5);
      expect(v.apk, Uri.parse(_apk));
      expect(v.apkNachAbi[1], Uri.parse(_apk32));
      expect(v.sha256, 'abc');
      expect(v.hinweise['de'], 'Neue Figuren.');
    });

    test('kaputtes oder unvollständiges JSON ergibt null', () {
      for (final t in [
        '',
        '{',
        '[]',
        'null',
        '{"version":"1","apk":"$_apk"}',
        '{"version":"1","build":"5","apk":"$_apk"}',
        '{"version":"1","build":0,"apk":"$_apk"}',
        '{"version":"1","build":5}',
        '{"version":"1","build":5,"apk":"http://github.com/a.apk"}',
        '{"version":"1","build":5,"apk":"https://example.org/a.apk"}',
        '{"version":"","build":5,"apk":"$_apk"}',
      ]) {
        expect(ApkVersion.ausJson(t), isNull, reason: t);
      }
    });
  });

  group('Versionscode', () {
    test('split-per-abi: ABI × 1000 + Build', () {
      expect(UpdatePruefer.buildAusVersionCode(2004), 4);
      expect(UpdatePruefer.abiAusVersionCode(2004), 2);
      expect(UpdatePruefer.buildAusVersionCode(4), 4);
      expect(UpdatePruefer.abiAusVersionCode(4), 0);
    });
  });

  group('UpdatePruefer', () {
    test('neuere Build-Nummer: Angebot mit passender APK', () async {
      final log = <Uri>[];
      final a = await _pruefer(client: _antwort(_json(), log: log)).pruefe();
      expect(a, isNotNull);
      expect(a!.neu.build, 5);
      expect(a.apk, Uri.parse(_apk));
      expect(log.single.toString(), apkVersionUrl);
    });

    test('32-Bit-Gerät (versionCode 1004) bekommt die 32-Bit-APK', () async {
      final a = await _pruefer(
        client: _antwort(_json()),
        versionCode: 1004,
      ).pruefe();
      expect(a!.apk, Uri.parse(_apk32));
    });

    test(
      'x86_64 ohne eigenen Eintrag: kein Angebot (APK passt nicht)',
      () async {
        final a = await _pruefer(
          client: _antwort(_json()),
          versionCode: 4004,
        ).pruefe();
        expect(a, isNull);
      },
    );

    test(
      'Universal-APK (versionCode ohne ABI) bekommt die Standard-APK',
      () async {
        final a = await _pruefer(
          client: _antwort(_json()),
          versionCode: 4,
        ).pruefe();
        expect(a!.apk, Uri.parse(_apk));
      },
    );

    test('zu große Antwort: kein Angebot', () async {
      final gross = _json().replaceFirst('"abc"', '"${'a' * 20000}"');
      expect(await _pruefer(client: _antwort(gross)).pruefe(), isNull);
    });

    test('gleichzeitige Aufrufe: nur ein Abruf', () async {
      final log = <Uri>[];
      final p = _pruefer(client: _antwort(_json(), log: log));
      final e = await Future.wait([p.pruefe(), p.pruefe()]);
      expect(e.whereType<UpdateAngebot>(), hasLength(1));
      expect(log, hasLength(1));
    });

    test('gleiche oder ältere Build-Nummer: kein Angebot', () async {
      for (final b in [4, 3]) {
        final a = await _pruefer(client: _antwort(_json(build: b))).pruefe();
        expect(a, isNull, reason: 'build $b');
      }
    });

    test('HTTP-Fehler, kaputtes JSON, Ausnahme: kein Angebot', () async {
      expect(
        await _pruefer(client: _antwort(_json(), status: 404)).pruefe(),
        isNull,
      );
      expect(await _pruefer(client: _antwort('<html>')).pruefe(), isNull);
      final wirft = MockClient((_) async => throw http.ClientException('x'));
      expect(await _pruefer(client: wirft).pruefe(), isNull);
    });

    test('unbekannter versionCode: kein Angebot, kein Abruf', () async {
      final log = <Uri>[];
      final p = UpdatePruefer(
        client: _antwort(_json(), log: log),
        versionCode: () async => throw Exception('kein Plugin'),
      );
      expect(await p.pruefe(), isNull);
      expect(log, isEmpty);
    });

    test('Zeitlimit: hängender Server ergibt still null', () async {
      final nie = Completer<http.Response>();
      final p = _pruefer(
        client: MockClient((_) => nie.future),
        zeitlimit: const Duration(milliseconds: 50),
      );
      final sw = Stopwatch()..start();
      expect(await p.pruefe(), isNull);
      expect(sw.elapsed, lessThan(const Duration(seconds: 2)));
    });

    test('höchstens alle 6 Stunden', () async {
      var jetzt = DateTime(2027, 1, 2, 8);
      final log = <Uri>[];
      final p = _pruefer(
        client: _antwort(_json(), log: log),
        uhr: () => jetzt,
      );
      expect(await p.pruefe(), isNotNull);
      jetzt = jetzt.add(const Duration(hours: 5, minutes: 59));
      expect(await p.pruefe(), isNull);
      expect(log, hasLength(1));
      jetzt = jetzt.add(const Duration(minutes: 1));
      expect(await p.pruefe(), isNotNull);
      expect(log, hasLength(2));
    });

    test('„Später“ unterdrückt diese Build-Nummer, nicht neuere', () async {
      var jetzt = DateTime(2027, 1, 2, 8);
      var body = _json(build: 5);
      final p = _pruefer(
        client: MockClient((_) async => http.Response(body, 200)),
        uhr: () => jetzt,
      );
      final a = await p.pruefe();
      p.spaeter(a!.neu.build);
      jetzt = jetzt.add(const Duration(hours: 7));
      expect(await p.pruefe(), isNull);
      body = _json(build: 6);
      jetzt = jetzt.add(const Duration(hours: 7));
      expect((await p.pruefe())!.neu.build, 6);
      // Neuer App-Start = neue Instanz: Build 5 wird wieder angeboten.
      body = _json(build: 5);
      expect(
        await _pruefer(
          client: MockClient((_) async => http.Response(body, 200)),
        ).pruefe(),
        isNotNull,
      );
    });
  });

  group('UpdateWaechter', () {
    Future<List<Uri>> pumpen(
      WidgetTester tester,
      UpdatePruefer pruefer, {
      Locale sprache = const Locale('de'),
      bool oeffnenGelingt = true,
    }) async {
      final geoeffnet = <Uri>[];
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(sprache),
          locale: sprache,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => UpdateWaechter(
            pruefer: pruefer,
            oeffne: (u) async {
              geoeffnet.add(u);
              return oeffnenGelingt;
            },
            child: child!,
          ),
          home: const Scaffold(body: Text('Menü')),
        ),
      );
      await tester.pumpAndSettle();
      return geoeffnet;
    }

    testWidgets('zeigt Hinweis, „Jetzt aktualisieren“ öffnet die APK', (
      tester,
    ) async {
      final geoeffnet = await pumpen(
        tester,
        _pruefer(client: _antwort(_json())),
      );
      expect(find.text('Neue Version 1.0.0-beta verfügbar'), findsOneWidget);
      expect(find.textContaining('Neue Figuren.'), findsOneWidget);
      await tester.tap(find.text('Jetzt aktualisieren'));
      await tester.pumpAndSettle();
      expect(geoeffnet, [Uri.parse(_apk)]);
      expect(find.text('Jetzt aktualisieren'), findsNothing);
    });

    testWidgets('„Später“ schließt und merkt sich die Build-Nummer', (
      tester,
    ) async {
      var jetzt = DateTime(2027, 1, 2, 8);
      final log = <Uri>[];
      var body = _json(build: 5);
      final p = _pruefer(
        client: MockClient((req) async {
          log.add(req.url);
          return http.Response.bytes(utf8.encode(body), 200);
        }),
        uhr: () => jetzt,
      );
      final geoeffnet = await pumpen(tester, p);
      await tester.tap(find.text('Später'));
      await tester.pumpAndSettle();
      expect(find.text('Später'), findsNothing);
      expect(geoeffnet, isEmpty);
      // Zurück in die App nach 7 h: dieselbe Build-Nummer nicht erneut.
      jetzt = jetzt.add(const Duration(hours: 7));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(log, hasLength(2), reason: 'Resume hat geprüft');
      expect(find.text('Später'), findsNothing);
      // Nach weiteren 7 h ist Build 6 da: der wird angeboten.
      body = _json(build: 6);
      jetzt = jetzt.add(const Duration(hours: 7));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(log, hasLength(3));
      expect(find.text('Später'), findsOneWidget);
    });

    testWidgets('Browser geht nicht auf: Hinweis bleibt stehen', (
      tester,
    ) async {
      final geoeffnet = await pumpen(
        tester,
        _pruefer(client: _antwort(_json())),
        oeffnenGelingt: false,
      );
      await tester.tap(find.text('Jetzt aktualisieren'));
      await tester.pumpAndSettle();
      expect(geoeffnet, hasLength(1));
      expect(find.text('Jetzt aktualisieren'), findsOneWidget);
    });

    testWidgets('Tippen neben den Hinweis = Später; Menü-Zustand bleibt', (
      tester,
    ) async {
      await pumpen(tester, _pruefer(client: _antwort(_json())));
      final vorher = tester.element(find.text('Menü'));
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      expect(find.text('Später'), findsNothing);
      // Kein Neuaufbau des Navigators durch das Ausblenden.
      expect(tester.element(find.text('Menü')), same(vorher));
    });

    testWidgets('kein Hinweis ohne neuere Version', (tester) async {
      await pumpen(tester, _pruefer(client: _antwort(_json(build: 4))));
      expect(find.text('Später'), findsNothing);
      expect(find.text('Menü'), findsOneWidget);
    });

    testWidgets('Texte in anderer Sprache (Englisch, Arabisch)', (
      tester,
    ) async {
      await pumpen(
        tester,
        _pruefer(client: _antwort(_json())),
        sprache: const Locale('en'),
      );
      expect(find.text('Update now'), findsOneWidget);
      // Hinweis nur auf Deutsch vorhanden: auf Englisch nicht anzeigen.
      expect(find.textContaining('Neue Figuren.'), findsNothing);
      await pumpen(
        tester,
        _pruefer(client: _antwort(_json())),
        sprache: const Locale('ar'),
      );
      expect(find.text('حدِّث الآن'), findsOneWidget);
    });
  });
}
