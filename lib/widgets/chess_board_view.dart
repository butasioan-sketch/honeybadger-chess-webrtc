// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../ui/hbc_theme.dart';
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

/// Bilddatei der gerenderten 3D-Figur (eigene Blender-Modelle,
/// tool/figuren/figuren.py), z. B. assets/figuren/wN.webp.
/// Wie viele Blickwinkel je Figur gerendert sind (siehe figuren.py).
const Map<String, int> figurWinkel = {
  'K': 8,
  'Q': 1,
  'R': 2,
  'B': 8,
  'N': 16,
  'P': 1,
};

/// Drehschritt eines Rahmens in Grad (0 = drehsymmetrisch).
const Map<String, double> figurSchritt = {
  'K': 45,
  'Q': 0,
  'R': 22.5,
  'B': 45,
  'N': 22.5,
  'P': 0,
};

/// Rahmen-Nummer für eine Brettdrehung (Radiant) und Seite.
int figurRahmen(String art, double drehung, {bool flipped = false}) {
  final schritt = figurSchritt[art]!;
  if (schritt == 0) return 0;
  final grad = drehung * 180 / math.pi + (flipped ? 180 : 0);
  return (grad / schritt).round() % (360 ~/ schritt) % figurWinkel[art]!;
}

String figurBild(ch.Piece p, {double drehung = 0, bool flipped = false}) {
  final t = p.type;
  final k = t == ch.Chess.KING
      ? 'K'
      : t == ch.Chess.QUEEN
      ? 'Q'
      : t == ch.Chess.ROOK
      ? 'R'
      : t == ch.Chess.BISHOP
      ? 'B'
      : t == ch.Chess.KNIGHT
      ? 'N'
      : 'P';
  final i = figurRahmen(k, drehung, flipped: flipped);
  final nr = i.toString().padLeft(2, '0');
  return 'assets/figuren/${p.color == ch.Chess.WHITE ? 'w' : 'b'}${k}_$nr.webp';
}

/// Alle zwölf Figurenbilder – zum Vorladen beim Start (kein Flackern).
/// Nur die Grundansicht (Rahmen 0) – weitere Winkel laden bei Bedarf.
final List<String> alleFigurBilder = [
  for (final f in ['w', 'b'])
    for (final k in ['K', 'Q', 'R', 'B', 'N', 'P'])
      'assets/figuren/$f${k}_00.webp',
];

/// Schlüssel für die ICU-Auswahl in pieceWhite/pieceBlack (app_de.arb).
const _figurSchluessel = {
  'k': 'king',
  'q': 'queen',
  'r': 'rook',
  'b': 'bishop',
  'n': 'knight',
  'p': 'pawn',
};

/// Was eine Bildschirmleser-Stimme für ein Feld ansagt, z. B.
/// „e2, weißer Bauer, ausgewählt“ oder „e4, leer, Zug möglich“.
/// Ohne BuildContext aufrufbar: nutzt die aktuelle App-Sprache ([tr]).
String feldBeschreibung(
  String square,
  ch.Piece? piece, {
  bool ausgewaehlt = false,
  bool ziel = false,
  bool letzterZug = false,
}) {
  final l = tr;
  final teile = <String>[square];
  if (piece == null) {
    teile.add(l.squareEmpty);
  } else {
    final art = _figurSchluessel[piece.type.name] ?? 'other';
    teile.add(
      piece.color == ch.Chess.WHITE ? l.pieceWhite(art) : l.pieceBlack(art),
    );
  }
  if (ausgewaehlt) teile.add(l.squareSelected);
  if (ziel) {
    teile.add(piece == null ? l.squareMovePossible : l.squareCapturePossible);
  }
  if (letzterZug) teile.add(l.squareLastMove);
  return teile.join(l.listSeparator);
}

/// Farben des Bretts „Münze“: abgeleitet vom Logo (Obsidian, gebürstetes
/// Gold, Elfenbein) – bewusst kein Grün wie bei allen anderen Schach-Apps.
class BrettFarben {
  BrettFarben._();
  static Color get hell => hbcPalette.feldHell;
  static Color get hellTief => hbcPalette.feldHellTief;
  static Color get dunkel => hbcPalette.feldDunkel;
  static Color get dunkelTief => hbcPalette.feldDunkelTief;
  static const gold = Color(0xFFD4AF37);
  static Color get goldHell => hbcPalette.rahmenHell;
  static Color get goldTief => hbcPalette.rahmenTief;
  static Color get schriftAufHell => hbcPalette.schriftAufHell;
  static Color get schriftAufDunkel => hbcPalette.schriftAufDunkel;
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

  /// Drehung des Bretts um die Hochachse (Radiant, nur in der
  /// Tischansicht): man „geht um den Tisch herum“.
  final double drehung;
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
    this.drehung = 0,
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
    // Das Brett ist immer links-nach-rechts: a1 bleibt aus Sicht von Weiß
    // unten links, auch wenn die App auf Arabisch, Hebräisch, Persisch oder
    // Urdu (rechts-nach-links) läuft. Schach-Koordinaten sind international.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: _baueBrett(),
    );
  }

  Widget _baueBrett() {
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
        final figurenMitTiefe = <(double, Widget)>[];
        final sinD = math.sin(drehung), cosD = math.cos(drehung);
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
              child: _Figur(
                piece: p,
                groesse: feld,
                aufrecht: tilted,
                drehung: drehung,
                flipped: flipped,
              ),
            );
            // Tiefe = Bildschirm-Höhe der Feldmitte nach der Drehung.
            final mx = c - 3.5, my = r - 3.5;
            final tiefe = mx * sinD + my * cosD;
            // Auch die zuletzt gezogene Figur nach Tiefe: sonst stünde sie
            // nach einer Drehung dauerhaft vor näheren Figuren.
            figurenMitTiefe.add((tiefe, w));
          }
        }
        figurenMitTiefe.sort((a, b) => a.$1.compareTo(b.$1));
        final figuren = [for (final f in figurenMitTiefe) f.$2];

        Widget brett = Container(
          width: seite,
          height: seite,
          padding: EdgeInsets.all(rahmen),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(rahmen * 0.9),
            gradient: LinearGradient(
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
            // Keine Beschneidung: hohe Figuren in Reihe 8 dürfen über den
            // Rand ragen (sonst fehlt z. B. das Königskreuz).
            clipBehavior: Clip.none,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                ...felder,
                // Feine dunkle Linie zwischen Goldrahmen und Feldern: das
                // Brett ist klar abgegrenzt, auch wo helles Feld an hellen
                // Rahmen stößt. Unter den Figuren (hohe Figuren in Reihe 8
                // ragen darüber).
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xB3140E08),
                          width: (rahmen * 0.12).clamp(1.0, 2.0),
                        ),
                      ),
                    ),
                  ),
                ),
                IgnorePointer(
                  // Felder sagen die Figur schon an; ohne das lägen die
                  // Glyphen für Bildschirmleser doppelt über den Feldern.
                  child: ExcludeSemantics(
                    child: Stack(clipBehavior: Clip.none, children: figuren),
                  ),
                ),
              ],
            ),
          ),
        );

        if (tilted) {
          brett = Transform(
            alignment: Alignment.center,
            // Gedreht passt das Quadrat nur verkleinert in den Rahmen.
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0011)
              ..rotateX(-tischNeigung)
              ..rotateZ(drehung)
              // Perspektive vergrößert den nahen Rand: gedreht etwas Reserve,
              // damit alle Felder in der Tippfläche bleiben.
              ..scaleByDouble(
                (drehung == 0 ? 1.0 : 0.92) / (cosD.abs() + sinD.abs()),
                (drehung == 0 ? 1.0 : 0.92) / (cosD.abs() + sinD.abs()),
                1,
                1,
              ),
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

/// Figur als gerendertes 3D-Bild: Weiß = Elfenbeinholz, Schwarz = Ebenholz,
/// Dame/König mit Goldakzenten, weicher Schatten mitgerendert.
class _Figur extends StatelessWidget {
  final ch.Piece piece;
  final double groesse;
  final bool aufrecht;

  final double drehung;
  final bool flipped;

  const _Figur({
    required this.piece,
    required this.groesse,
    required this.aufrecht,
    this.drehung = 0,
    this.flipped = false,
  });

  @override
  Widget build(BuildContext context) {
    // Gerenderte Figur: Bildkasten 1,7 Felder groß, Sockelmitte bei 80 %
    // der Feldhöhe – hohe Figuren ragen (wie echte) ins Feld dahinter.
    final kasten = groesse * 1.7;
    Widget bild = Image.asset(
      figurBild(piece, drehung: drehung, flipped: flipped),
      width: kasten,
      height: kasten,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) => _schriftFigur(),
    );
    if (aufrecht) {
      bild = Transform(
        alignment: const Alignment(0, 0.78),
        // Erst die Brettdrehung aufheben, dann aufstellen: die Figur
        // steht immer dem Betrachter zugewandt, ihr Bild zeigt die
        // passende Seite (Rahmen).
        transform: Matrix4.rotationZ(-drehung)..rotateX(tischNeigung),
        child: bild,
      );
    }
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: (groesse - kasten) / 2,
          top: groesse * 0.80 - kasten * (455 / 512),
          width: kasten,
          height: kasten,
          child: bild,
        ),
      ],
    );
  }

  /// Ersatz, falls ein Bild fehlt: Figur aus der Schachschrift.
  Widget _schriftFigur() {
    final weiss = piece.color == ch.Chess.WHITE;
    final fs = groesse * 0.82;
    return Center(
      child: Text(
        pieceGlyph(piece.type),
        style: TextStyle(
          fontFamily: pieceFontFamily,
          fontSize: fs,
          height: 1,
          color: weiss ? BrettFarben.elfenbein : BrettFarben.obsidian,
        ),
      ),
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
    // Letzter Zug / Auswahl hellen das Feld auf: dort auf dunklem Feld
    // dunkle Schrift (>= 4,5:1 auch unter der Goldtönung).
    final beschrift = hell
        ? BrettFarben.schriftAufHell
        : (isLastMove || isSelected)
        ? const Color(0xFF1A120A)
        : BrettFarben.schriftAufDunkel;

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
