import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/legal_markdown.dart';

void main() {
  test('Ueberschriften, Punkte und Absaetze werden erkannt', () {
    const md =
        '# Titel\n\n## Teil\n\nIoan Butas\nKaiserstraße 143\n\n'
        '- **Fett:** ein langer Punkt, der über mehr als eine Zeile geht und\n'
        '  hier weitergeht.\n';
    expect(leseLegalMarkdown(md), const [
      LegalBlock(LegalBlockArt.titel, 'Titel'),
      LegalBlock(LegalBlockArt.ueberschrift, 'Teil'),
      LegalBlock(LegalBlockArt.absatz, 'Ioan Butas\nKaiserstraße 143'),
      LegalBlock(
        LegalBlockArt.punkt,
        '**Fett:** ein langer Punkt, der über mehr als eine Zeile geht und hier weitergeht.',
      ),
    ]);
  });

  test('langer Fliesstext wird zu einem Absatz verbunden', () {
    const md =
        'Honey Badger Chess braucht kein Konto, hat keinen eigenen Server, zeigt\n'
        'keine Werbung.';
    expect(
      leseLegalMarkdown(md).single.text,
      'Honey Badger Chess braucht kein Konto, hat keinen eigenen Server, zeigt keine Werbung.',
    );
  });

  test('fett wird als eigenes Stück ausgezeichnet', () {
    final s = fettSpans('a **b** c', const TextStyle());
    expect(s.map((e) => e.text), ['a ', 'b', ' c']);
    expect(s[1].style!.fontWeight, FontWeight.bold);
  });

  for (final pfad in ['docs/legal/IMPRESSUM.md', 'docs/legal/PRIVACY.de.md']) {
    test('$pfad: kein Text geht beim Lesen verloren', () {
      final md = File(pfad).readAsStringSync();
      final bloecke = leseLegalMarkdown(md);
      expect(bloecke.first.art, LegalBlockArt.titel);
      final alles = bloecke
          .map((b) => b.text)
          .join(' ')
          .replaceAll(RegExp(r'\s+'), ' ');
      for (final wort
          in md
              .replaceAll(RegExp(r'^#+ |^- ', multiLine: true), '')
              .split(RegExp(r'\s+'))) {
        if (wort.isNotEmpty) expect(alles, contains(wort), reason: wort);
      }
      expect(alles, isNot(contains('##')));
    });
  }
}
