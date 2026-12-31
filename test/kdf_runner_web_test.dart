import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/visual_chess_cipher.dart';

// Im Browser gibt es kein Isolate.run - der Web-Build muss PBKDF2 direkt
// rechnen, sonst wirft der Cipher-Knopf still einen UnsupportedError
// (gefunden im Preview-Test 31.12.2026, Paket 2 / HB-03).
void main() {
  test('Web nutzt die direkte PBKDF2-Ausfuehrung ohne Isolate', () {
    expect(identical(kdfRunnerFuer(web: true), deriveKeyBytesInline), isTrue);
  });

  test('Android/Desktop rechnet weiter im eigenen Isolate', () {
    expect(identical(kdfRunnerFuer(web: false), deriveKeyBytesInline), isFalse);
  });

  test('beide Wege liefern denselben Schluessel', () async {
    final req = KdfRequest('geheim12345'.codeUnits, List<int>.filled(16, 7));
    final direkt = await kdfRunnerFuer(web: true)(req);
    final isolate = await kdfRunnerFuer(web: false)(req);
    expect(direkt, hasLength(32));
    expect(isolate, equals(direkt));
  });

  test('ausserhalb des Browsers ist der Isolate-Weg voreingestellt', () {
    expect(identical(deriveKeyBytesRunner, deriveKeyBytesInline), isFalse);
  });
}
