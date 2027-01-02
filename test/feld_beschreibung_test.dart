import 'package:chess/chess.dart' as ch;
import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/widgets/chess_board_view.dart';

void main() {
  final spiel = ch.Chess();

  test('Figuren werden richtig angesagt', () {
    expect(feldBeschreibung('e2', spiel.get('e2')), 'e2, weißer Bauer');
    expect(feldBeschreibung('d8', spiel.get('d8')), 'd8, schwarze Dame');
    expect(feldBeschreibung('d1', spiel.get('d1')), 'd1, weiße Dame');
    expect(feldBeschreibung('g8', spiel.get('g8')), 'g8, schwarzer Springer');
    expect(feldBeschreibung('e1', spiel.get('e1')), 'e1, weißer König');
  });

  test('Zustände werden ergänzt', () {
    expect(
      feldBeschreibung('e2', spiel.get('e2'), ausgewaehlt: true),
      'e2, weißer Bauer, ausgewählt',
    );
    expect(feldBeschreibung('e4', null, ziel: true), 'e4, leer, Zug möglich');
    expect(
      feldBeschreibung('d5', spiel.get('d7'), ziel: true, letzterZug: true),
      'd5, schwarzer Bauer, schlagen möglich, letzter Zug',
    );
  });
}
