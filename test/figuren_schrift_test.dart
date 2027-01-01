// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:chess/chess.dart' as ch;
import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/widgets/chess_board_view.dart';

// Ohne mitgelieferte Schrift laedt der Web-Build die Figuren-Glyphen von
// fonts.gstatic.com nach (Preview-Test 31.12.2026, Paket 2 / HB-03).
void main() {
  testWidgets('alle 32 Figuren nutzen die mitgelieferte Schrift', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 400,
            height: 400,
            child: ChessBoardView(game: ch.Chess()),
          ),
        ),
      ),
    );
    const glyphen = {'♚', '♛', '♜', '♝', '♞', '♟'};
    final figuren = tester
        .widgetList<Text>(find.byType(Text))
        .where((t) => glyphen.contains(t.data))
        .toList();
    // Drei Ebenen je Figur (Schatten, Kontur, Füllung) → 32 Figuren = 96 Texte.
    expect(figuren, hasLength(96));
    for (final t in figuren) {
      expect(t.style?.fontFamily, pieceFontFamily);
    }
  });

  test('Schrift + Lizenz liegen im Repo und stehen in pubspec.yaml', () {
    final ttf = File('assets/fonts/NotoSansSymbols2-Schach.ttf');
    expect(ttf.existsSync(), isTrue);
    final kopf = ttf.readAsBytesSync().sublist(0, 4);
    expect(kopf, [0, 1, 0, 0]); // TrueType-Signatur
    expect(
      File('assets/fonts/OFL.txt').readAsStringSync(),
      contains('SIL OPEN FONT LICENSE Version 1.1'),
    );
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('family: $pieceFontFamily'));
    expect(
      pubspec,
      contains('asset: assets/fonts/NotoSansSymbols2-Schach.ttf'),
    );
    expect(pubspec, contains('- assets/fonts/OFL.txt'));
  });
}
