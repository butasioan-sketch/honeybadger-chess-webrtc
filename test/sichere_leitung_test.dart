import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/crypto_service.dart';
import 'package:honey_badger_chess/raum/sichere_leitung.dart';

/// Kanal-Attrappe: was hier gesendet wird, kommt auf der Gegenseite an –
/// absichtlich ohne zu warten, damit viele Nachrichten gleichzeitig
/// eintreffen (der Fall, an dem die ungesicherte Nutzung scheiterte).
class _Kanal implements RohKanal {
  _Kanal? gegenueber;
  void Function(String)? _f;
  final gesendet = <String>[];

  @override
  Future<void> sende(String text) async {
    gesendet.add(text);
    gegenueber!._f!(text);
  }

  @override
  Future<int> gepuffert() async => 0;

  @override
  set beiNachricht(void Function(String text) f) => _f = f;
}

Future<(CryptoService, CryptoService)> _paar() async {
  final a = CryptoService();
  final b = CryptoService();
  await a.generateKeyPair();
  await b.generateKeyPair();
  a.setRole(isHost: true);
  b.setRole(isHost: false);
  final ap = await a.myPublicKeyBytes();
  final bp = await b.myPublicKeyBytes();
  await a.deriveSharedKey(
    remotePublicKeyBytes: bp,
    myPublicKeyBytes: ap,
    mySdp: 'offer',
    remoteSdp: 'answer',
  );
  await b.deriveSharedKey(
    remotePublicKeyBytes: ap,
    myPublicKeyBytes: bp,
    mySdp: 'answer',
    remoteSdp: 'offer',
  );
  return (a, b);
}

void main() {
  test('200 gleichzeitig gesendete Nachrichten kommen vollständig und '
      'in Reihenfolge an', () async {
    final (ca, cb) = await _paar();
    final ka = _Kanal();
    final kb = _Kanal();
    ka.gegenueber = kb;
    kb.gegenueber = ka;
    final a = SichereLeitung(ka, ca);
    final b = SichereLeitung(kb, cb);

    final angekommen = <int>[];
    final alle = Completer<void>();
    b.nachrichten.listen((m) {
      angekommen.add(m['n'] as int);
      if (angekommen.length == 200) alle.complete();
    });

    // Ohne await hintereinander: 200 Verschlüsselungen laufen gleichzeitig.
    final auftraege = [
      for (var i = 0; i < 200; i++) a.sende({'n': i}),
    ];
    await Future.wait(auftraege);
    await alle.future.timeout(const Duration(seconds: 10));

    expect(angekommen, List.generate(200, (i) => i));
    // Auf der Leitung steht nur Geheimtext.
    expect(ka.gesendet.any((g) => g.contains('"n"')), isFalse);
  });

  test('Antworten in Gegenrichtung laufen parallel sauber', () async {
    final (ca, cb) = await _paar();
    final ka = _Kanal();
    final kb = _Kanal();
    ka.gegenueber = kb;
    kb.gegenueber = ka;
    final a = SichereLeitung(ka, ca);
    final b = SichereLeitung(kb, cb);
    final beiA = <int>[];
    final beiB = <int>[];
    a.nachrichten.listen((m) => beiA.add(m['n'] as int));
    b.nachrichten.listen((m) => beiB.add(m['n'] as int));
    await Future.wait([
      for (var i = 0; i < 50; i++) ...[
        a.sende({'n': i}),
        b.sende({'n': i}),
      ],
    ]);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(beiA, List.generate(50, (i) => i));
    expect(beiB, List.generate(50, (i) => i));
  });

  test('Überflutung trennt die Leitung', () async {
    final (ca, _) = await _paar();
    final k = _Kanal();
    final l = SichereLeitung(k, ca);
    String? grund;
    l.beiAbbruch = (g) => grund = g;
    k._f!('x' * (SichereLeitung.maxNachricht + 1));
    expect(l.geschlossen, isTrue);
    expect(grund, contains('zu viel'));
  });

  test('Sendefehler trennt die Leitung und meldet den Fehler', () async {
    final (ca, _) = await _paar();
    final k = _KaputterKanal();
    final l = SichereLeitung(k, ca);
    String? grund;
    l.beiAbbruch = (g) => grund = g;
    await expectLater(l.sende({'n': 1}), throwsA(anything));
    expect(l.geschlossen, isTrue);
    expect(grund, contains('Senden'));
    await expectLater(l.sende({'n': 2}), throwsA(isA<StateError>()));
  });
}

class _KaputterKanal implements RohKanal {
  @override
  Future<void> sende(String text) async => throw Exception('Kanal weg');
  @override
  Future<int> gepuffert() async => 0;
  @override
  set beiNachricht(void Function(String text) f) {}
}
