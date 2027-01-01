// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:chess/chess.dart' as ch;

/// Schriftfamilie der Figuren-Glyphen: mitgeliefert (assets/fonts, OFL),
/// damit der Web-Build keine Schrift von fonts.gstatic.com nachlaedt.
const String pieceFontFamily = 'HbcSchach';

/// Unicode-Glyphe fuer eine Schachfigur (fuer alle Brett-Darstellungen der
/// App gleich).
String pieceGlyph(ch.PieceType t) {
  if (t == ch.Chess.KING) return '♚';
  if (t == ch.Chess.QUEEN) return '♛';
  if (t == ch.Chess.ROOK) return '♜';
  if (t == ch.Chess.BISHOP) return '♝';
  if (t == ch.Chess.KNIGHT) return '♞';
  return '♟';
}

const _figurName = {
  'k': 'König',
  'q': 'Dame',
  'r': 'Turm',
  'b': 'Läufer',
  'n': 'Springer',
  'p': 'Bauer',
};

/// Was eine Bildschirmleser-Stimme für ein Feld ansagt, z. B.
/// „e2, weißer Bauer, ausgewählt“ oder „e4, leer, Zug möglich“.
String feldBeschreibung(
  String square,
  ch.Piece? piece, {
  bool ausgewaehlt = false,
  bool ziel = false,
  bool letzterZug = false,
}) {
  final teile = <String>[square];
  if (piece == null) {
    teile.add('leer');
  } else {
    final weiss = piece.color == ch.Chess.WHITE;
    final name = _figurName[piece.type.name] ?? 'Figur';
    final weiblich = name == 'Dame';
    teile.add(
      '${weiss ? (weiblich ? 'weiße' : 'weißer') : (weiblich ? 'schwarze' : 'schwarzer')} $name',
    );
  }
  if (ausgewaehlt) teile.add('ausgewählt');
  if (ziel) teile.add(piece == null ? 'Zug möglich' : 'schlagen möglich');
  if (letzterZug) teile.add('letzter Zug');
  return teile.join(', ');
}

/// Farben des Bretts „Münze“: abgeleitet vom Logo (Obsidian, gebürstetes
/// Gold, Elfenbein) – bewusst kein Grün wie bei allen anderen Schach-Apps.
class BrettFarben {
  BrettFarben._();
  static const hell = Color(0xFFEADFC8); // Elfenbein
  static const hellTief = Color(0xFFDCCDAE);
  static const dunkel = Color(0xFF9C7A4A); // Honigholz
  static const dunkelTief = Color(0xFF7E5F36);
  static const gold = Color(0xFFD4AF37);
  static const goldHell = Color(0xFFF3D98B);
  static const goldTief = Color(0xFF8A6A1F);
  static const obsidian = Color(0xFF14110D);
  static const elfenbein = Color(0xFFF6EEDC);
  static const schachRot = Color(0xFFE0483A);
}

/// Wie stark die Tischansicht kippt (Radiant um die X-Achse).
const double tischNeigung = 0.62;

/// Wiederverwendbares 8x8-Schachbrett. Enthaelt keine Spiellogik - die
/// liefert der Aufrufer ueber [game] (aktuelle Stellung) und die
/// Highlight-/Callback-Parameter. Wird von der lokalen Partie, der
/// Online-Partie und dem Cipher-Playback gemeinsam genutzt.
///
/// [tilted] = Tischansicht: dasselbe Brett perspektivisch gekippt, Figuren
/// stehen aufrecht mit Schatten. Reines Flutter (Transform), daher auf
/// jedem Gerät und im Browser gleich – und Antippen trifft trotz Neigung
/// das richtige Feld, weil Flutter Treffer durch die Matrix zurückrechnet.
class ChessBoardView extends StatelessWidget {
  final ch.Chess game;
  final String? selected;
  final Set<String> targets;
  final String? lastFrom;
  final String? lastTo;
  final bool flipped;
  final bool tilted;
  final void Function(String square)? onSquareTap;

  const ChessBoardView({
    super.key,
    required this.game,
    this.selected,
    this.targets = const {},
    this.lastFrom,
    this.lastTo,
    this.flipped = false,
    this.tilted = false,
    this.onSquareTap,
  });

  String _feld(int row, int col) =>
      '${String.fromCharCode(97 + col)}${8 - row}';

  /// Bildschirm-Zeile/Spalte eines Feldes (berücksichtigt [flipped]).
  (int, int) _position(String square) {
    final col = square.codeUnitAt(0) - 97;
    final row = 8 - int.parse(square.substring(1));
    return flipped ? (7 - row, 7 - col) : (row, col);
  }

  String? _koenigImSchach() {
    if (!game.in_check) return null;
    for (var r = 0; r < 8; r++) {
      for (var c = 0; c < 8; c++) {
        final sq = _feld(r, c);
        final p = game.get(sq);
        if (p != null && p.type == ch.Chess.KING && p.color == game.turn) {
          return sq;
        }
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final seite = constraints.biggest.shortestSide;
        final rahmen = (seite * 0.035).clamp(6.0, 18.0);
        final innen = seite - 2 * rahmen;
        final feld = innen / 8;
        final schach = _koenigImSchach();

        final felder = <Widget>[];
        for (var r = 0; r < 8; r++) {
          for (var c = 0; c < 8; c++) {
            final row = flipped ? 7 - r : r;
            final col = flipped ? 7 - c : c;
            final sq = _feld(row, col);
            felder.add(
              Positioned(
                left: c * feld,
                top: r * feld,
                width: feld,
                height: feld,
                child: _Feld(
                  key: ValueKey('square_$sq'),
                  square: sq,
                  hell: (row + col) % 2 == 0,
                  piece: game.get(sq),
                  isSelected: sq == selected,
                  isTarget: targets.contains(sq),
                  isLastMove: sq == lastFrom || sq == lastTo,
                  imSchach: sq == schach,
                  zeigeRang: c == 0,
                  zeigeLinie: r == 7,
                  onTap: onSquareTap == null ? null : () => onSquareTap!(sq),
                ),
              ),
            );
          }
        }

        // Nach Bildschirmzeile von hinten nach vorn zeichnen (in der
        // Tischansicht verdecken nahe Figuren die fernen), die gerade
        // ziehende Figur zuletzt, damit sie über allem gleitet.
        final figuren = <Widget>[];
        Widget? ziehend;
        for (var r = 0; r < 8; r++) {
          for (var c = 0; c < 8; c++) {
            final sq = _feld(flipped ? 7 - r : r, flipped ? 7 - c : c);
            final p = game.get(sq);
            if (p == null) continue;
            final ziel = Offset(c * feld, r * feld);
            var start = ziel;
            if (sq == lastTo && lastFrom != null) {
              final (vr, vc) = _position(lastFrom!);
              start = Offset(vc * feld, vr * feld);
            }
            final w = _GleitendeFigur(
              key: ValueKey('figur_${sq}_${lastFrom}_$lastTo'),
              start: start,
              ziel: ziel,
              groesse: feld,
              child: _Figur(piece: p, groesse: feld, aufrecht: tilted),
            );
            if (sq == lastTo) {
              ziehend = w;
            } else {
              figuren.add(w);
            }
          }
        }
        if (ziehend != null) figuren.add(ziehend);

        Widget brett = Container(
          width: seite,
          height: seite,
          padding: EdgeInsets.all(rahmen),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(rahmen * 0.9),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                BrettFarben.goldHell,
                BrettFarben.gold,
                BrettFarben.goldTief,
                BrettFarben.gold,
              ],
              stops: [0, 0.35, 0.7, 1],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0xAA000000),
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(rahmen * 0.4),
            clipBehavior: tilted ? Clip.none : Clip.antiAlias,
            child: Stack(
              clipBehavior: tilted ? Clip.none : Clip.hardEdge,
              children: [
                ...felder,
                IgnorePointer(
                  // Felder sagen die Figur schon an; ohne das lägen die
                  // Glyphen für Bildschirmleser doppelt über den Feldern.
                  child: ExcludeSemantics(child: Stack(children: figuren)),
                ),
              ],
            ),
          ),
        );

        if (tilted) {
          brett = Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0011)
              ..rotateX(-tischNeigung),
            child: brett,
          );
        }
        return SizedBox(
          width: seite,
          height: seite,
          child: Center(child: brett),
        );
      },
    );
  }
}

/// Figur, die bei einem neuen Zug vom Start- zum Zielfeld gleitet.
class _GleitendeFigur extends StatelessWidget {
  final Offset start;
  final Offset ziel;
  final double groesse;
  final Widget child;

  const _GleitendeFigur({
    super.key,
    required this.start,
    required this.ziel,
    required this.groesse,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (start == ziel) {
      return Positioned(
        left: ziel.dx,
        top: ziel.dy,
        width: groesse,
        height: groesse,
        child: child,
      );
    }
    return TweenAnimationBuilder<Offset>(
      tween: Tween(begin: start, end: ziel),
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, pos, kind) => Positioned(
        left: pos.dx,
        top: pos.dy,
        width: groesse,
        height: groesse,
        child: kind!,
      ),
    );
  }
}

/// Figur mit Kontur: Weiß = Elfenbein mit dunkler Kante, Schwarz = Obsidian
/// mit Goldkante (wie die Münze). Gut lesbar auf hellen und dunklen Feldern.
class _Figur extends StatelessWidget {
  final ch.Piece piece;
  final double groesse;
  final bool aufrecht;

  const _Figur({
    required this.piece,
    required this.groesse,
    required this.aufrecht,
  });

  @override
  Widget build(BuildContext context) {
    final weiss = piece.color == ch.Chess.WHITE;
    final glyph = pieceGlyph(piece.type);
    final fs = groesse * (aufrecht ? 0.92 : 0.82);
    TextStyle stil(Paint? p, Color? farbe) => TextStyle(
      fontFamily: pieceFontFamily,
      fontSize: fs,
      height: 1,
      foreground: p,
      color: farbe,
    );
    final kante = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = fs * (weiss ? 0.07 : 0.06)
      ..strokeJoin = StrokeJoin.round
      ..color = weiss ? BrettFarben.obsidian : BrettFarben.gold;

    Widget figur = Stack(
      alignment: Alignment.center,
      children: [
        // Weicher Schlagschatten der Figurform selbst (kein Kreis-Fleck).
        Text(
          glyph,
          style: stil(null, const Color(0x00000000)).copyWith(
            shadows: [
              Shadow(
                color: const Color(0x73000000),
                blurRadius: fs * 0.06,
                offset: Offset(0, fs * 0.04),
              ),
            ],
          ),
        ),
        Text(glyph, style: stil(kante, null)),
        Text(
          glyph,
          style:
              stil(
                null,
                weiss ? BrettFarben.elfenbein : BrettFarben.obsidian,
              ).copyWith(
                shadows: [
                  Shadow(
                    color: weiss
                        ? const Color(0x55FFFFFF)
                        : const Color(0x33D4AF37),
                    blurRadius: fs * 0.02,
                    offset: Offset(-fs * 0.01, -fs * 0.015),
                  ),
                ],
              ),
        ),
      ],
    );

    if (!aufrecht) return Center(child: figur);
    // Tischansicht: Figur aufstellen (Gegen-Drehung) und Schatten darunter.
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Positioned(
          bottom: groesse * 0.1,
          child: Container(
            width: groesse * 0.78,
            height: groesse * 0.34,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(groesse),
              gradient: const RadialGradient(
                colors: [Color(0x70000000), Color(0x00000000)],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: groesse * 0.16,
          child: Transform(
            alignment: Alignment.bottomCenter,
            transform: Matrix4.rotationX(tischNeigung),
            child: figur,
          ),
        ),
      ],
    );
  }
}

class _Feld extends StatelessWidget {
  final String square;
  final bool hell;
  final ch.Piece? piece;
  final bool isSelected;
  final bool isTarget;
  final bool isLastMove;
  final bool imSchach;
  final bool zeigeRang;
  final bool zeigeLinie;
  final VoidCallback? onTap;

  const _Feld({
    super.key,
    required this.square,
    required this.hell,
    required this.piece,
    required this.isSelected,
    required this.isTarget,
    required this.isLastMove,
    required this.imSchach,
    required this.zeigeRang,
    required this.zeigeLinie,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final grund = hell ? BrettFarben.hell : BrettFarben.dunkel;
    final tief = hell ? BrettFarben.hellTief : BrettFarben.dunkelTief;
    final beschrift = hell ? BrettFarben.dunkelTief : BrettFarben.hell;

    return Semantics(
      button: onTap != null,
      // Kein selected:-Zustand: „ausgewählt“ steht schon im Label (sonst doppelt).
      label: feldBeschreibung(
        square,
        piece,
        ausgewaehlt: isSelected,
        ziel: isTarget,
        letzterZug: isLastMove,
      ),
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, c) {
            final s = c.maxWidth;
            return Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [grund, tief],
                      ),
                    ),
                  ),
                ),
                if (isLastMove)
                  const Positioned.fill(
                    child: ColoredBox(color: Color(0x8CF3D98B)),
                  ),
                if (isSelected)
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: const Color(0x66D4AF37),
                        border: Border.all(
                          color: BrettFarben.goldHell,
                          width: s * 0.05,
                        ),
                      ),
                    ),
                  ),
                if (imSchach)
                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [Color(0xEEE0483A), Color(0x00E0483A)],
                          stops: [0.25, 1],
                        ),
                      ),
                    ),
                  ),
                if (zeigeRang)
                  Positioned(
                    left: s * 0.05,
                    top: s * 0.02,
                    child: Text(
                      square.substring(1),
                      style: TextStyle(
                        fontSize: s * 0.2,
                        fontWeight: FontWeight.w700,
                        color: beschrift,
                      ),
                    ),
                  ),
                if (zeigeLinie)
                  Positioned(
                    right: s * 0.06,
                    bottom: s * 0.01,
                    child: Text(
                      square.substring(0, 1),
                      style: TextStyle(
                        fontSize: s * 0.2,
                        fontWeight: FontWeight.w700,
                        color: beschrift,
                      ),
                    ),
                  ),
                if (isTarget && piece == null)
                  Center(
                    child: Container(
                      width: s * 0.28,
                      height: s * 0.28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xCCD4AF37),
                        border: Border.all(
                          color: const Color(0x99000000),
                          width: s * 0.025,
                        ),
                      ),
                    ),
                  ),
                if (isTarget && piece != null)
                  Positioned.fill(
                    child: Padding(
                      padding: EdgeInsets.all(s * 0.04),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xDDD4AF37),
                            width: s * 0.08,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
