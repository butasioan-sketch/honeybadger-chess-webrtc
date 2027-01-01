// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Kleiner Markdown-Leser nur fuer die eigenen Rechtstexte in docs/legal/.
/// Kann genau das, was dort vorkommt: `#`/`##`-Ueberschriften, `- `-Listen,
/// **fett** und Absaetze. Keine neue Abhaengigkeit, kein HTML, keine Links.
enum LegalBlockArt { titel, ueberschrift, punkt, absatz }

class LegalBlock {
  final LegalBlockArt art;
  final String text;
  const LegalBlock(this.art, this.text);

  @override
  bool operator ==(Object other) =>
      other is LegalBlock && other.art == art && other.text == text;

  @override
  int get hashCode => Object.hash(art, text);

  @override
  String toString() => '$art: $text';
}

/// Zeilen ab dieser Laenge gelten als umbrochener Fliesstext und werden mit
/// der naechsten Zeile verbunden. Kurze Zeilen (Anschrift, Telefon) bleiben
/// eigene Zeilen.
const int _umbruchLaenge = 55;

List<LegalBlock> leseLegalMarkdown(String md) {
  final bloecke = <LegalBlock>[];
  LegalBlockArt? art;
  final puffer = StringBuffer();
  var letzteZeile = '';

  void abschliessen() {
    if (art != null && puffer.isNotEmpty) {
      bloecke.add(LegalBlock(art!, puffer.toString().trim()));
    }
    art = null;
    puffer.clear();
    letzteZeile = '';
  }

  for (final roh in md.split('\n')) {
    final zeile = roh.trimRight();
    if (zeile.trim().isEmpty) {
      abschliessen();
    } else if (zeile.startsWith('## ')) {
      abschliessen();
      bloecke.add(
        LegalBlock(LegalBlockArt.ueberschrift, zeile.substring(3).trim()),
      );
    } else if (zeile.startsWith('# ')) {
      abschliessen();
      bloecke.add(LegalBlock(LegalBlockArt.titel, zeile.substring(2).trim()));
    } else if (zeile.startsWith('- ')) {
      abschliessen();
      art = LegalBlockArt.punkt;
      puffer.write(zeile.substring(2).trim());
      letzteZeile = zeile;
    } else if (art == null) {
      art = LegalBlockArt.absatz;
      puffer.write(zeile.trim());
      letzteZeile = zeile;
    } else {
      // Fortsetzung: Fliesstext verbinden, kurze Zeilen einzeln lassen.
      puffer.write(
        letzteZeile.length >= _umbruchLaenge || art == LegalBlockArt.punkt
            ? ' '
            : '\n',
      );
      puffer.write(zeile.trim());
      letzteZeile = zeile;
    }
  }
  abschliessen();
  return bloecke;
}

/// Zerlegt **fett** in Textstuecke.
List<TextSpan> fettSpans(String text, TextStyle basis) {
  final teile = text.split('**');
  return [
    for (var i = 0; i < teile.length; i++)
      if (teile[i].isNotEmpty)
        TextSpan(
          text: teile[i],
          style: i.isOdd ? basis.copyWith(fontWeight: FontWeight.bold) : basis,
        ),
  ];
}

/// Baut die Widgets fuer einen Rechtstext.
List<Widget> legalWidgets(BuildContext context, String md) {
  final theme = Theme.of(context).textTheme;
  final basis = theme.bodyMedium ?? const TextStyle(fontSize: 14);
  final widgets = <Widget>[];
  for (final b in leseLegalMarkdown(md)) {
    switch (b.art) {
      case LegalBlockArt.titel:
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(b.text, style: theme.headlineSmall),
          ),
        );
      case LegalBlockArt.ueberschrift:
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 6),
            child: Text(b.text, style: theme.titleMedium),
          ),
        );
      case LegalBlockArt.punkt:
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('•  ', style: basis),
                Expanded(
                  child: Text.rich(
                    TextSpan(children: fettSpans(b.text, basis)),
                  ),
                ),
              ],
            ),
          ),
        );
      case LegalBlockArt.absatz:
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text.rich(TextSpan(children: fettSpans(b.text, basis))),
          ),
        );
    }
  }
  return widgets;
}
