// Zugansage für Bildschirmleser (TalkBack, VoiceOver, NVDA im Browser).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:chess/chess.dart' as ch;

import 'l10n/l10n.dart';

const _art = {
  'k': 'king',
  'q': 'queen',
  'r': 'rook',
  'b': 'bishop',
  'n': 'knight',
  'p': 'pawn',
};

String _figur(AppLocalizations l, ch.Color farbe, ch.PieceType typ) {
  final art = _art[typ.name] ?? 'other';
  return farbe == ch.Chess.WHITE ? l.pieceWhite(art) : l.pieceBlack(art);
}

/// Text der Ansage für den eben gespielten [zug]; [nachher] ist die
/// Stellung NACH dem Zug (für Schach, Matt und Patt).
/// Beispiel: „weißer Springer nach f3“, „schwarze Dame schlägt auf e4.
/// Schach!“, „Weiß: kurze Rochade“.
String zugAnsage(AppLocalizations l, ch.Move zug, ch.Chess nachher) {
  final seite = zug.color == ch.Chess.WHITE ? l.sideWhite : l.sideBlack;
  String text;
  if (zug.flags & ch.Chess.BITS_KSIDE_CASTLE != 0) {
    text = l.announceCastleShort(seite);
  } else if (zug.flags & ch.Chess.BITS_QSIDE_CASTLE != 0) {
    text = l.announceCastleLong(seite);
  } else {
    final figur = _figur(l, zug.color, zug.piece);
    text = zug.captured != null
        ? l.announceCapture(figur, zug.toAlgebraic)
        : l.announceMove(figur, zug.toAlgebraic);
    if (zug.promotion != null) {
      text = l.announcePromotion(text, _figur(l, zug.color, zug.promotion!));
    }
  }
  if (nachher.in_checkmate) return l.announceCheckmate(text);
  if (nachher.in_stalemate) return l.announceStalemate(text);
  if (nachher.in_check) return l.announceCheck(text);
  return text;
}

/// Sagt den Zug über den Bildschirmleser an (ohne Bildschirmleser: nichts).
void sageZugAn(BuildContext context, ch.Move zug, ch.Chess nachher) {
  if (!context.mounted) return;
  SemanticsService.sendAnnouncement(
    View.of(context),
    zugAnsage(context.l10n, zug, nachher),
    Directionality.of(context),
  );
}
