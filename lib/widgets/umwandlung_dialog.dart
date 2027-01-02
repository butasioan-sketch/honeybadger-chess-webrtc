// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:chess/chess.dart' as ch;

import '../l10n/l10n.dart';
import '../ui/hbc_theme.dart';
import 'chess_board_view.dart' show pieceFontFamily, pieceGlyph;

/// Figuren zur Auswahl, in der üblichen Reihenfolge (Dame zuerst).
const List<({String code, ch.PieceType typ, String art})> umwandlungsFiguren = [
  (code: 'q', typ: ch.Chess.QUEEN, art: 'queen'),
  (code: 'r', typ: ch.Chess.ROOK, art: 'rook'),
  (code: 'b', typ: ch.Chess.BISHOP, art: 'bishop'),
  (code: 'n', typ: ch.Chess.KNIGHT, art: 'knight'),
];

/// Fragt, in welche Figur ein Bauer umgewandelt wird. Liefert 'q', 'r',
/// 'b' oder 'n' – oder `null`, wenn der Dialog ohne Wahl geschlossen wurde
/// (dann wird der Zug nicht ausgeführt).
Future<String?> zeigeUmwandlungsDialog(
  BuildContext context, {
  required bool weiss,
}) {
  return showDialog<String>(
    context: context,
    builder: (ctx) {
      final l = ctx.l10n;
      return SimpleDialog(
        title: Text(l.promotionTitle),
        children: [
          for (final f in umwandlungsFiguren)
            SimpleDialogOption(
              key: ValueKey('umwandlung_${f.code}'),
              onPressed: () => Navigator.of(ctx).pop(f.code),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: weiss
                            ? const Color(0xFF2A2420)
                            : const Color(0xFFE9DFC8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        pieceGlyph(f.typ),
                        style: TextStyle(
                          fontFamily: pieceFontFamily,
                          fontSize: 32,
                          height: 1,
                          color: weiss
                              ? const Color(0xFFF7F1E3)
                              : const Color(0xFF14110D),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      weiss ? l.pieceWhite(f.art) : l.pieceBlack(f.art),
                      style: TextStyle(fontSize: 17, color: HbcColors.ink),
                    ),
                  ),
                ],
              ),
            ),
        ],
      );
    },
  );
}
