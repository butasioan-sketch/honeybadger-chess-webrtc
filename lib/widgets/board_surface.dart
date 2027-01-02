import 'dart:math' as math;

import 'package:chess/chess.dart' as ch;
// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import 'chess_board_view.dart';

/// Gemeinsamer Contract fuer Draufsicht und Tischansicht. [use3D] = Tisch-
/// ansicht (perspektivisch gekipptes Brett, aufrechte Figuren). Die alte
/// flutter_cube-Engine ist entfernt: sie schnitt Dreiecke an der Kamera
/// nicht ab (schwarzes Dreieck, abgeschnittene Figuren im Browser).
class BoardSurface extends StatefulWidget {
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
  State<BoardSurface> createState() => _BoardSurfaceState();
}

/// Tischansicht mit 360°: seitlich wischen dreht das Brett, die Knöpfe
/// ⟲ ⟳ drehen in 45°-Schritten, Doppeltippen auf den Knopf stellt gerade.
class _BoardSurfaceState extends State<BoardSurface> {
  double _drehung = 0;

  void _dreheUm(double winkel) => setState(() {
    _drehung = (_drehung + winkel) % (2 * math.pi);
  });

  @override
  Widget build(BuildContext context) {
    final brett = ChessBoardView(
      game: widget.game,
      selected: widget.selected,
      targets: widget.targets,
      lastFrom: widget.lastFrom,
      lastTo: widget.lastTo,
      flipped: widget.flipped,
      tilted: widget.use3D,
      drehung: widget.use3D ? _drehung : 0,
      onSquareTap: widget.onSquareTap,
    );
    if (!widget.use3D) return brett;
    // Knöpfe unter dem Brett, nie über spielbaren Feldern. Auch in
    // RTL-Sprachen links = nach links drehen (Directionality.ltr).
    return Directionality(
      textDirection: TextDirection.ltr,
      child: _mitDrehKnoepfen(context, brett),
    );
  }

  Widget _mitDrehKnoepfen(BuildContext context, Widget brett) {
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.deferToChild,
            onHorizontalDragUpdate: (d) => _dreheUm(d.delta.dx * 0.012),
            child: Center(child: brett),
          ),
        ),
        SizedBox(
          height: 44,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: context.l10n.boardRotateLeft,
                onPressed: () => _dreheUm(-math.pi / 4),
                icon: const Icon(Icons.rotate_left),
              ),
              IconButton(
                tooltip: context.l10n.boardRotateReset,
                onPressed: _drehung.abs() > 0.01
                    ? () => setState(() => _drehung = 0)
                    : null,
                icon: const Icon(Icons.center_focus_strong_outlined),
              ),
              IconButton(
                tooltip: context.l10n.boardRotateRight,
                onPressed: () => _dreheUm(math.pi / 4),
                icon: const Icon(Icons.rotate_right),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
