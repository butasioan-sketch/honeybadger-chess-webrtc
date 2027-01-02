import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/widgets/chess_board_view.dart';

void main() {
  test('symmetrische Figuren haben immer Rahmen 0', () {
    for (final d in [0.0, 1.0, 2.5, 5.9]) {
      expect(figurRahmen('P', d), 0);
      expect(figurRahmen('Q', d, flipped: true), 0);
    }
  });

  test('Springer: 16 Rahmen je 22,5°, Gegenseite = +8', () {
    expect(figurRahmen('N', 0), 0);
    expect(figurRahmen('N', math.pi / 8), 1);
    expect(figurRahmen('N', math.pi), 8);
    expect(figurRahmen('N', 0, flipped: true), 8);
    expect(figurRahmen('N', 2 * math.pi - 0.01), 0);
  });

  test('König/Läufer: 8 Rahmen je 45°', () {
    expect(figurRahmen('K', math.pi / 4), 1);
    expect(figurRahmen('B', 0, flipped: true), 4);
    expect(figurRahmen('K', 7 * math.pi / 4), 7);
  });

  test('Turm: Zinnen wiederholen sich alle 45° (2 Rahmen)', () {
    expect(figurRahmen('R', 0), 0);
    expect(figurRahmen('R', math.pi / 8), 1);
    expect(figurRahmen('R', math.pi / 4), 0);
  });

  test('jede berechnete Bilddatei liegt im Repo', () {
    // Alle Rahmen aller Figuren, beide Farben.
    for (final art in figurWinkel.keys) {
      for (var i = 0; i < figurWinkel[art]!; i++) {
        for (final f in ['w', 'b']) {
          final pfad =
              'assets/figuren/$f${art}_${i.toString().padLeft(2, '0')}.webp';
          expect(File(pfad).existsSync(), isTrue, reason: pfad);
        }
      }
    }
  });
}
