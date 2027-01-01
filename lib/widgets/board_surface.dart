import 'package:chess/chess.dart' as ch;
// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'chess_board_view.dart';

/// Gemeinsamer Contract fuer Draufsicht und Tischansicht. [use3D] = Tisch-
/// ansicht (perspektivisch gekipptes Brett, aufrechte Figuren). Die alte
/// flutter_cube-Engine ist entfernt: sie schnitt Dreiecke an der Kamera
/// nicht ab (schwarzes Dreieck, abgeschnittene Figuren im Browser).
class BoardSurface extends StatelessWidget {
  final ch.Chess game;
  final bool use3D;
  final String? selected;
  final Set<String> targets;
  final String? lastFrom;
  final String? lastTo;
  final bool flipped;
  final void Function(String square)? onSquareTap;

  const BoardSurface({
    super.key,
    required this.game,
    required this.use3D,
    this.selected,
    this.targets = const {},
    this.lastFrom,
    this.lastTo,
    this.flipped = false,
    this.onSquareTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChessBoardView(
      game: game,
      selected: selected,
      targets: targets,
      lastFrom: lastFrom,
      lastTo: lastTo,
      flipped: flipped,
      tilted: use3D,
      onSquareTap: onSquareTap,
    );
  }
}
