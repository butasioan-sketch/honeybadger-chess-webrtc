// Mehrsprachigkeit: Sprachauswahl, RTL, Vollständigkeit der ARB-Dateien.
//
// Die ARB-Tests (Schlüssel, Platzhalter) laufen über ALLE Dateien in
// lib/l10n/ – jede neue Sprache wird damit automatisch mitgeprüft.
import 'dart:convert';
import 'dart:io';

import 'package:chess/chess.dart' as ch;
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:honey_badger_chess/l10n/l10n.dart';
import 'package:honey_badger_chess/l10n/sprache.dart';
import 'package:honey_badger_chess/legal_screen.dart';
import 'package:honey_badger_chess/main.dart';
import 'package:honey_badger_chess/widgets/chess_board_view.dart';

import 'hilfe/l10n_app.dart';

const _rtl = {'ar', 'fa', 'he', 'ur'};

Map<String, dynamic> _arb(File f) =>
    jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;

List<File> _arbDateien() =>
    Directory('lib/l10n')
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.arb'))
        .toList()
      ..sort((a, b) => a.path.compareTo(b.path));

Set<String> _texte(Map<String, dynamic> arb) =>
    arb.keys.where((k) => !k.startsWith('@')).toSet();

/// Platzhalternamen in einer ICU-Nachricht: `{name}` oder `{name, plural…`,
/// aber nicht Auswahlzweige wie `king{…}` (davor steht ein Buchstabe).
Set<String> _platzhalterIn(String text) => RegExp(
  r'(^|[^\w])\{(\w+)\s*[,}]',
).allMatches(text).map((m) => m.group(2)!).toSet();

Future<void> _pumpApp(
  WidgetTester tester, {
  Size groesse = const Size(400, 800),
  Locale? sprache,
}) async {
  SharedPreferences.setMockInitialValues({
    'onboarding_seen': true,
    if (sprache != null) 'hbc_sprache': sprache.toLanguageTag(),
  });
  await ladeSprache();
  tester.view.physicalSize = groesse;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const HoneyBadgerChessApp());
  await tester.pump();
}

void _geraeteSprache(WidgetTester tester, List<Locale> sprachen) {
  tester.platformDispatcher.localesTestValue = sprachen;
  tester.platformDispatcher.localeTestValue = sprachen.first;
}

void main() {
  group('ARB-Dateien', () {
    final vorlage = _arb(File('lib/l10n/app_de.arb'));
    final schluessel = _texte(vorlage);

    test('Vorlage: jeder Text hat eine Beschreibung für Übersetzer', () {
      for (final k in schluessel) {
        final meta = vorlage['@$k'];
        expect(meta, isA<Map<String, dynamic>>(), reason: '@$k fehlt');
        expect(
          (meta as Map)['description'],
          isA<String>().having((s) => s.length, 'Länge', greaterThan(5)),
          reason: '@$k braucht eine description',
        );
      }
    });

    test('jede Sprache hat genau die Schlüssel der Vorlage', () {
      for (final f in _arbDateien()) {
        final arb = _arb(f);
        final texte = _texte(arb);
        expect(
          schluessel.difference(texte),
          isEmpty,
          reason: '${f.path}: fehlende Schlüssel',
        );
        expect(
          texte.difference(schluessel),
          isEmpty,
          reason: '${f.path}: Schlüssel, die es in app_de.arb nicht gibt',
        );
        final name = f.uri.pathSegments.last;
        final code = name.substring(4, name.length - 4);
        expect(arb['@@locale'], code, reason: '${f.path}: @@locale');
        for (final k in texte) {
          expect(
            (arb[k] as String).trim(),
            isNotEmpty,
            reason: '${f.path}: $k ist leer',
          );
        }
      }
    });

    test('Platzhalter stimmen in allen Sprachen mit der Vorlage überein', () {
      for (final k in schluessel) {
        final meta = vorlage['@$k'] as Map<String, dynamic>;
        final erwartet =
            ((meta['placeholders'] as Map<String, dynamic>?) ?? const {}).keys
                .toSet();
        expect(
          _platzhalterIn(vorlage[k] as String),
          erwartet,
          reason: 'app_de.arb: $k benutzt andere Platzhalter als deklariert',
        );
        for (final f in _arbDateien()) {
          final text = _arb(f)[k];
          if (text is! String) continue; // meldet der Schlüssel-Test
          expect(
            _platzhalterIn(text),
            erwartet,
            reason: '${f.path}: $k hat andere Platzhalter als app_de.arb',
          );
        }
      }
    });

    test('jede ARB-Datei ist eine unterstützte Sprache', () {
      final codes = AppLocalizations.supportedLocales
          .map((l) => l.toLanguageTag().replaceAll('-', '_'))
          .toSet();
      for (final f in _arbDateien()) {
        final name = f.uri.pathSegments.last;
        expect(codes, contains(name.substring(4, name.length - 4)));
      }
    });

    test('jede unterstützte Sprache hat einen Eigennamen', () {
      for (final l in AppLocalizations.supportedLocales) {
        expect(sprachNamen, contains(l.languageCode), reason: '$l');
      }
    });
  });

  group('Sprache wählen', () {
    testWidgets('englisches Gerät: englische Startseite', (tester) async {
      _geraeteSprache(tester, const [Locale('en', 'US')]);
      await _pumpApp(tester);
      expect(find.text('Play the Badger'), findsOneWidget);
      expect(find.text('Two players'), findsOneWidget);
      expect(find.text('Secret message'), findsOneWidget);
      expect(find.text('Gegen den Dachs'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('österreichisches Gerät: Deutsch', (tester) async {
      _geraeteSprache(tester, const [Locale('de', 'AT')]);
      await _pumpApp(tester);
      expect(find.text('Gegen den Dachs'), findsOneWidget);
    });

    testWidgets('unbekannte Gerätesprache: Englisch', (tester) async {
      _geraeteSprache(tester, const [Locale('qx')]);
      await _pumpApp(tester);
      expect(find.text('Play the Badger'), findsOneWidget);
    });

    testWidgets('gespeicherte Wahl schlägt die Gerätesprache', (tester) async {
      _geraeteSprache(tester, const [Locale('de')]);
      SharedPreferences.setMockInitialValues({
        'onboarding_seen': true,
        'hbc_sprache': 'en',
      });
      await ladeSprache();
      expect(hbcSprache.value, const Locale('en'));
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const HoneyBadgerChessApp());
      await tester.pump();
      expect(find.text('Play the Badger'), findsOneWidget);
    });

    testWidgets('Kachel Sprache: Liste im Eigennamen, Wahl wird gespeichert', (
      tester,
    ) async {
      await _pumpApp(tester);
      await tester.tap(find.text('Sprache'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sprache-geraet')), findsOneWidget);
      expect(find.text('Gerätesprache'), findsOneWidget);
      expect(find.text('Deutsch'), findsOneWidget);
      expect(find.text('English'), findsWidgets);

      // Suche filtert (auch nach englischem Namen).
      await tester.enterText(find.byKey(const Key('sprache-suche')), 'engl');
      await tester.pump();
      expect(find.text('Deutsch'), findsNothing);

      await tester.tap(find.byKey(const Key('sprache-en')));
      await tester.pumpAndSettle();
      expect(find.text('Play the Badger'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('hbc_sprache'), 'en');
      // Texte ohne BuildContext folgen der Wahl.
      expect(tr.sideWhite, 'White');

      // Zurück zur Gerätesprache (Test: Deutsch).
      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('sprache-geraet')));
      await tester.pumpAndSettle();
      expect(find.text('Gegen den Dachs'), findsOneWidget);
      expect(prefs.getString('hbc_sprache'), isNull);
    });

    testWidgets('Startseite läuft in keiner Sprache über (Handy und schmal)', (
      tester,
    ) async {
      for (final l in AppLocalizations.supportedLocales) {
        for (final groesse in const [Size(360, 640), Size(320, 568)]) {
          await _pumpApp(tester, groesse: groesse, sprache: l);
          expect(tester.takeException(), isNull, reason: '$l bei $groesse');
          expect(
            find.text(lookupAppLocalizations(l).languageTitle),
            findsOneWidget,
          );
        }
      }
    });
  });

  group('Rechts-nach-links', () {
    testWidgets(
      'RTL-Umgebung: App gespiegelt, Brett bleibt LTR (a1 unten links)',
      (tester) async {
        await tester.pumpWidget(
          hbcTestApp(
            home: Directionality(
              textDirection: TextDirection.rtl,
              child: Scaffold(
                body: SizedBox(
                  width: 400,
                  height: 400,
                  child: ChessBoardView(game: ch.Chess()),
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        final feld = find.byKey(const ValueKey('square_a1'));
        expect(
          Directionality.of(tester.element(find.byType(Scaffold))),
          TextDirection.rtl,
        );
        expect(Directionality.of(tester.element(feld)), TextDirection.ltr);
        final a1 = tester.getCenter(feld);
        final h1 = tester.getCenter(find.byKey(const ValueKey('square_h1')));
        final a8 = tester.getCenter(find.byKey(const ValueKey('square_a8')));
        expect(a1.dx, lessThan(h1.dx), reason: 'a-Linie links');
        expect(a1.dy, greaterThan(a8.dy), reason: '1. Reihe unten');
      },
    );

    testWidgets('jede RTL-Sprache der App spiegelt, das Brett nicht', (
      tester,
    ) async {
      final rtl = AppLocalizations.supportedLocales.where(
        (l) => _rtl.contains(l.languageCode),
      );
      for (final l in rtl) {
        await tester.pumpWidget(
          hbcTestApp(
            locale: l,
            home: Scaffold(
              body: SizedBox(
                width: 400,
                height: 400,
                child: ChessBoardView(game: ch.Chess()),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(
          Directionality.of(tester.element(find.byType(Scaffold))),
          TextDirection.rtl,
          reason: '$l',
        );
        final a1 = tester.getCenter(find.byKey(const ValueKey('square_a1')));
        final h1 = tester.getCenter(find.byKey(const ValueKey('square_h1')));
        expect(a1.dx, lessThan(h1.dx), reason: '$l: a1 links');
      }
    });
  });

  group('Texte ohne BuildContext', () {
    test('Feld-Ansage folgt der Sprache', () {
      final spiel = ch.Chess();
      setzeAktuelleSprache(lookupAppLocalizations(const Locale('en')));
      expect(feldBeschreibung('d8', spiel.get('d8')), 'd8, black queen');
      expect(
        feldBeschreibung('e4', null, ziel: true),
        'e4, empty, move possible',
      );
      setzeAktuelleSprache(lookupAppLocalizations(const Locale('de')));
      expect(feldBeschreibung('d8', spiel.get('d8')), 'd8, schwarze Dame');
    });
  });

  group('Rechtstexte', () {
    Future<void> oeffneDatenschutz(WidgetTester tester, Locale l) async {
      // Zwischengespeicherte Asset-Futures stammen aus der Test-Uhr des
      // vorigen Tests und würden nie fertig.
      rootBundle.clear();
      await tester.pumpWidget(hbcTestApp(locale: l, home: const LegalScreen()));
      await tester.tap(find.text(lookupAppLocalizations(l).legalPrivacy));
      await tester.pump();
      // Asset echt laden lassen (läuft außerhalb der Test-Uhr).
      for (var i = 0; i < 20; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 100));
        if (find.byType(CircularProgressIndicator).evaluate().isEmpty) break;
      }
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(CircularProgressIndicator), findsNothing);
    }

    testWidgets('andere Sprache: Hinweis „deutsche Fassung verbindlich“', (
      tester,
    ) async {
      await oeffneDatenschutz(tester, const Locale('en'));
      expect(
        find.byKey(const Key('legal-deutsch-verbindlich')),
        findsOneWidget,
      );
      expect(
        find.textContaining('German version is legally binding'),
        findsOneWidget,
      );
    });

    testWidgets('Deutsch: kein Hinweis', (tester) async {
      await oeffneDatenschutz(tester, const Locale('de'));
      expect(find.byKey(const Key('legal-deutsch-verbindlich')), findsNothing);
    });
  });
}
