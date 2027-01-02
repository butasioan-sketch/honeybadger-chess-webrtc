import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Datenschutz: Die Web-Fassung lädt keine Dateien von fremden Servern.
/// Ersatzschriften (Arabisch, Chinesisch …) kommen von der eigenen Adresse.
void main() {
  test('flutter_bootstrap.js lädt Ersatzschriften von der eigenen Adresse', () {
    final js = File('web/flutter_bootstrap.js').readAsStringSync();
    expect(js, contains('fontFallbackBaseUrl: "schriften/"'));
    expect(js, isNot(contains('gstatic')));
  });

  test('Schriften-Skript ist vorhanden und ausführbar', () {
    final f = File('tool/schriften_holen.sh');
    expect(f.existsSync(), isTrue);
    expect(f.statSync().modeString(), contains('x'));
  });
}
