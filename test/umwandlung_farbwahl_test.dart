// Widget-Tests: Umwandlungsauswahl, Farbwahl gegen den Computer, Zugansage.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:chess/chess.dart' as ch;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:honey_badger_chess/game_screen.dart';
import 'package:honey_badger_chess/l10n/l10n.dart';
import 'package:honey_badger_chess/widgets/verbindungs_hilfe.dart';
import 'package:honey_badger_chess/zugansage.dart';

import 'hilfe/l10n_app.dart';

const _kurzVorUmwandlung = '7k/4P3/8/8/8/8/8/K7 w - - 0 1';

/// Fängt die Bildschirmleser-Ansagen ab.
List<String> _ansagenMitschneiden(WidgetTester tester) {
  final ansagen = <String>[];
  tester.binding.defaultBinaryMessenger.setMockDecodedMessageHandler<dynamic>(
    SystemChannels.accessibility,
    (m) async {
      final map = m as Map;
      if (map['type'] == 'announce') {
        ansagen.add((map['data'] as Map)['message'] as String);
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger
        .setMockDecodedMessageHandler<dynamic>(
          SystemChannels.accessibility,
          null,
        ),
  );
  return ansagen;
}

Future<void> _ziehe(WidgetTester tester, String von, String nach) async {
  await tester.tap(find.byKey(ValueKey('square_$von')));
  await tester.pump();
  await tester.tap(find.byKey(ValueKey('square_$nach')));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('Umwandlungsauswahl', () {
    for (final (code, name) in [
      ('q', 'weiße Dame'),
      ('r', 'weißer Turm'),
      ('b', 'weißer Läufer'),
      ('n', 'weißer Springer'),
    ]) {
      testWidgets('Wahl $code setzt $name auf e8', (tester) async {
        final ansagen = _ansagenMitschneiden(tester);
        await tester.pumpWidget(
          hbcTestApp(
            home: const GameScreen(
              vsComputer: false,
              startFen: _kurzVorUmwandlung,
            ),
          ),
        );
        await tester.pump();
        await _ziehe(tester, 'e7', 'e8');
        expect(find.text('Umwandeln in …'), findsOneWidget);
        for (final c in ['q', 'r', 'b', 'n']) {
          expect(find.byKey(ValueKey('umwandlung_$c')), findsOneWidget);
        }
        await tester.tap(find.byKey(ValueKey('umwandlung_$code')));
        await tester.pumpAndSettle();
        expect(find.text('Umwandeln in …'), findsNothing);
        // ignore: avoid_print
        print(
          'DEBUG exc=${tester.takeException()} status=${find.textContaining('am Zug').evaluate().map((e) => (e.widget as Text).data).toList()}',
        );
        // ignore: avoid_print
        print(
          'DEBUG $code ansagen=$ansagen labels=${tester.semantics.find(find.byKey(const ValueKey('square_e8'))).label}',
        );
        expect(find.bySemanticsLabel(RegExp('^e8, $name')), findsOneWidget);
        expect(find.bySemanticsLabel(RegExp('^e7, leer')), findsOneWidget);
        expect(ansagen.last, contains('Umwandlung in $name'));
      });
    }

    testWidgets('Dialog ohne Wahl geschlossen: kein Zug', (tester) async {
      await tester.pumpWidget(
        hbcTestApp(
          home: const GameScreen(
            vsComputer: false,
            startFen: _kurzVorUmwandlung,
          ),
        ),
      );
      await tester.pump();
      await _ziehe(tester, 'e7', 'e8');
      await tester.tapAt(const Offset(5, 5)); // neben den Dialog
      await tester.pumpAndSettle();
      expect(find.text('Umwandeln in …'), findsNothing);
      expect(
        find.bySemanticsLabel(RegExp('^e7, weißer Bauer')),
        findsOneWidget,
      );
      expect(find.text('Weiß am Zug'), findsOneWidget);
    });
  });

  group('Farbwahl gegen den Computer', () {
    testWidgets('Schwarz: Brett gedreht, Dachs eröffnet, Wahl gespeichert', (
      tester,
    ) async {
      await tester.pumpWidget(
        hbcTestApp(home: const GameScreen(vsComputer: true)),
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('farbwahl')));
      await tester.pumpAndSettle();
      expect(find.text('Mit Weiß spielen'), findsOneWidget);
      expect(find.text('Farbe zufällig'), findsOneWidget);
      await tester.tap(find.text('Mit Schwarz spielen'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(find.textContaining('Du spielst Schwarz'), findsOneWidget);
      expect(find.text('Schwarz am Zug'), findsOneWidget);
      final a1 = tester.getCenter(find.byKey(const ValueKey('square_a1')));
      final a8 = tester.getCenter(find.byKey(const ValueKey('square_a8')));
      expect(a1.dy, lessThan(a8.dy), reason: 'Schwarz unten');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(aiFarbePrefsKey), 'b');
    });

    testWidgets('gespeicherte Wahl Schwarz gilt beim nächsten Start', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({aiFarbePrefsKey: 'b'});
      await tester.pumpWidget(
        hbcTestApp(home: const GameScreen(vsComputer: true)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(find.textContaining('Du spielst Schwarz'), findsOneWidget);
      expect(find.text('Schwarz am Zug'), findsOneWidget);
    });

    testWidgets('Weiß (Standard): Mensch zieht zuerst', (tester) async {
      await tester.pumpWidget(
        hbcTestApp(home: const GameScreen(vsComputer: true)),
      );
      await tester.pump();
      expect(find.textContaining('Du spielst Weiß'), findsOneWidget);
      expect(find.text('Weiß am Zug'), findsOneWidget);
    });
  });

  group('Zugansage', () {
    final l = lookupAppLocalizations(const Locale('de'));
    ch.Move letzter(ch.Chess g) => g.history.last.move;

    test('normaler Zug, Schlag, Rochade', () {
      final g = ch.Chess();
      g.move('Nf3');
      expect(zugAnsage(l, letzter(g), g), 'weißer Springer nach f3');
      final s = ch.Chess.fromFEN('4k3/8/8/3p4/4P3/8/8/4K2R w K - 0 1');
      s.move('exd5');
      expect(zugAnsage(l, letzter(s), s), 'weißer Bauer schlägt auf d5');
      s.move('Kd7');
      s.move('O-O');
      expect(zugAnsage(l, letzter(s), s), 'Weiß: kurze Rochade');
    });

    test('Schach, Matt und Patt haben eigene Ansagen', () {
      final schach = ch.Chess.fromFEN('4k3/8/8/8/8/8/8/R3K3 w - - 0 1')
        ..move({'from': 'a1', 'to': 'a8'});
      expect(
        zugAnsage(l, letzter(schach), schach),
        'weißer Turm nach a8. Schach!',
      );
      final matt = ch.Chess.fromFEN('6k1/5ppp/8/8/8/8/8/R3K3 w - - 0 1')
        ..move({'from': 'a1', 'to': 'a8'});
      expect(
        zugAnsage(l, letzter(matt), matt),
        'weißer Turm nach a8. Schachmatt.',
      );
      final patt = ch.Chess.fromFEN('7k/8/6K1/8/8/8/8/5Q2 w - - 0 1')
        ..move({'from': 'f1', 'to': 'f7'});
      expect(
        zugAnsage(l, letzter(patt), patt),
        'weiße Dame nach f7. Patt – Remis.',
      );
    });

    test('Ansage folgt der Sprache (Englisch)', () {
      final en = lookupAppLocalizations(const Locale('en'));
      final g = ch.Chess()..move('Nf3');
      expect(zugAnsage(en, letzter(g), g), contains('f3'));
      expect(zugAnsage(en, letzter(g), g), isNot(contains('nach')));
    });

    testWidgets('Zug auf dem Brett wird angesagt', (tester) async {
      final ansagen = _ansagenMitschneiden(tester);
      await tester.pumpWidget(
        hbcTestApp(home: const GameScreen(vsComputer: false)),
      );
      await tester.pump();
      await _ziehe(tester, 'e2', 'e4');
      expect(ansagen, ['weißer Bauer nach e4']);
    });
  });

  group('Kurz-Hilfe Verbinden', () {
    testWidgets('4 Schritte, STUN-Hinweis, in keiner Sprache Überlauf', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      for (final sprache in AppLocalizations.supportedLocales) {
        await tester.pumpWidget(
          hbcTestApp(
            locale: sprache,
            home: Builder(
              builder: (ctx) => Scaffold(
                body: TextButton(
                  onPressed: () => zeigeVerbindungsHilfe(ctx),
                  child: const Text('?'),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('?'));
        await tester.pumpAndSettle();
        final l = lookupAppLocalizations(sprache);
        expect(find.text(l.connHelpStep1), findsOneWidget, reason: '$sprache');
        expect(find.text(l.connHelpNetwork), findsOneWidget);
        expect(l.connHelpNetwork, contains('STUN'));
        expect(tester.takeException(), isNull, reason: '$sprache');
        await tester.tap(find.text(l.close));
        await tester.pumpAndSettle();
      }
    });
  });
}
