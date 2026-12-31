import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Rechtstexte, die die App im Menuepunkt "Rechtliches" ausliefert
/// (siehe pubspec.yaml `assets` und lib/legal_screen.dart).
const _rechtstexte = ['docs/legal/IMPRESSUM.md', 'docs/legal/PRIVACY.de.md'];

/// Platzhalter aus dem frueheren Geruest. Keiner davon darf ausgeliefert
/// werden (HB-14).
const _verbotenePlatzhalter = [
  '[ANBIETER]',
  '[ADRESSE]',
  '[EMAIL]',
  '[STUN-HINWEIS',
];

/// Gibt alle verbotenen Platzhalter zurueck, die in [text] stehen.
List<String> gefundenePlatzhalter(String text) =>
    _verbotenePlatzhalter.where(text.contains).toList();

void main() {
  test('Platzhalter-Erkennung schlaegt an (Selbsttest)', () {
    expect(gefundenePlatzhalter('Name: [ANBIETER]'), ['[ANBIETER]']);
    expect(gefundenePlatzhalter('[STUN-HINWEIS: x]'), ['[STUN-HINWEIS']);
    expect(gefundenePlatzhalter('Ioan Butas'), isEmpty);
  });

  test('Rechtstexte sind als Assets eingetragen', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final pfad in _rechtstexte) {
      expect(pubspec, contains('- $pfad'), reason: pfad);
    }
  });

  for (final pfad in _rechtstexte) {
    test('$pfad enthaelt keinen Geruest-Platzhalter', () {
      final text = File(pfad).readAsStringSync();
      expect(text.trim(), isNotEmpty);
      expect(gefundenePlatzhalter(text), isEmpty, reason: pfad);
    });
  }
}
