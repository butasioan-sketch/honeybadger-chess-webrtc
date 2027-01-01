import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/raum/raum_dienst.dart';

/// Zwei Räume, direkt verbunden (ohne Netz/Krypto). [stoerer] darf jede
/// Nachricht von A nach B verändern oder verwerfen (null).
({RaumDienst a, RaumDienst b}) paar({
  Map<String, dynamic>? Function(Map<String, dynamic>)? stoerer,
}) {
  final zuA = StreamController<Map<String, dynamic>>();
  final zuB = StreamController<Map<String, dynamic>>();
  final a = RaumDienst(
    eingang: zuA.stream,
    sende: (m) async {
      final x = stoerer == null ? m : stoerer(Map.of(m));
      if (x != null) zuB.add(x);
    },
  );
  final b = RaumDienst(eingang: zuB.stream, sende: (m) async => zuA.add(m));
  return (a: a, b: b);
}

Future<void> warte() => Future<void>.delayed(const Duration(milliseconds: 50));

Uint8List zufallsDaten(int n) {
  final r = Random(7);
  return Uint8List.fromList(List.generate(n, (_) => r.nextInt(256)));
}

void main() {
  test('Text kommt an und wird bestätigt', () async {
    final p = paar();
    await p.a.sendeText('Hallo Dachs');
    await warte();
    expect(p.b.nachrichten.single.text, 'Hallo Dachs');
    expect(p.b.nachrichten.single.vonMir, isFalse);
    expect(p.b.ungelesen, 1);
    expect(p.a.nachrichten.single.angekommen, isTrue);
  });

  test('Datei über mehrere Teile kommt unverändert an', () async {
    final p = paar();
    final daten = zufallsDaten(RaumDienst.teilGroesse * 3 + 123);
    await p.a.sendeDatei('ordner/bild.png', 'image/png', daten);
    await warte();
    final n = p.b.nachrichten.single;
    expect(n.dateiName, 'bild.png');
    expect(n.istBild, isTrue);
    expect(n.daten, daten);
    expect(n.fehler, isNull);
    expect(p.a.nachrichten.single.angekommen, isTrue);
  });

  test('veränderter Teil wird über die Prüfsumme erkannt', () async {
    final p = paar(
      stoerer: (m) {
        if (m['t'] == 'teil' && m['i'] == 1) {
          m['d'] = 'AAAA${(m['d'] as String).substring(4)}';
        }
        return m;
      },
    );
    await p.a.sendeDatei(
      'x.pdf',
      'application/pdf',
      zufallsDaten(RaumDienst.teilGroesse * 2 + 5),
    );
    await warte();
    final n = p.b.nachrichten.single;
    expect(n.daten, isNull);
    expect(n.fehler, contains('Prüfsumme'));
    expect(p.a.nachrichten.single.angekommen, isFalse);
  });

  test('fehlender Teil verwirft die Datei', () async {
    final p = paar(stoerer: (m) => m['t'] == 'teil' && m['i'] == 0 ? null : m);
    await p.a.sendeDatei(
      'a.bin',
      'application/octet-stream',
      zufallsDaten(RaumDienst.teilGroesse * 2),
    );
    await warte();
    expect(p.b.nachrichten.single.daten, isNull);
    expect(p.b.nachrichten.single.fehler, isNotNull);
  });

  test('Dateinamen werden entschärft', () {
    expect(RaumDienst.sichererName('../../etc/passwd'), 'passwd');
    expect(RaumDienst.sichererName('C:\\x\\a<b>.txt'), 'a_b_.txt');
    expect(RaumDienst.sichererName('..'), 'datei');
  });

  test('zu großer Text wird abgelehnt', () async {
    final p = paar();
    expect(
      () => p.a.sendeText('x' * (RaumDienst.maxTextLaenge + 1)),
      throwsArgumentError,
    );
  });

  test('Mini-Teile statt voller Teile werden abgewiesen', () async {
    final zuB = StreamController<Map<String, dynamic>>();
    final b = RaumDienst(eingang: zuB.stream, sende: (m) async {});
    zuB.add({
      't': 'datei',
      'id': 'x1',
      'name': 'a.bin',
      'mime': 'application/octet-stream',
      'groesse': RaumDienst.teilGroesse * 2,
      'teile': 2,
      'sha': 'AAAA',
    });
    zuB.add({'t': 'teil', 'id': 'x1', 'i': 0, 'd': 'AAAA'}); // 3 Byte
    await warte();
    expect(b.nachrichten.single.fehler, contains('falsche Länge'));
  });

  test('mehr Teile als angekündigt werden abgewiesen', () async {
    final zuB = StreamController<Map<String, dynamic>>();
    final b = RaumDienst(eingang: zuB.stream, sende: (m) async {});
    zuB.add({
      't': 'datei',
      'id': 'x2',
      'name': 'a.bin',
      'mime': 'application/octet-stream',
      'groesse': 3,
      'teile': 1,
      'sha': 'AAAA',
    });
    zuB.add({'t': 'teil', 'id': 'x2', 'i': 0, 'd': 'AAAA'});
    zuB.add({'t': 'teil', 'id': 'x2', 'i': 1, 'd': 'AAAA'});
    await warte();
    // Ein Teil zu viel = Manipulation: ganze Datei verworfen.
    expect(b.nachrichten.single.fehler, contains('Reihenfolge'));
    expect(b.nachrichten.single.daten, isNull);
  });

  test('unsichtbare Richtungszeichen werden aus Namen entfernt', () {
    expect(RaumDienst.sichererName('rechnung\u202Efdp.exe'), 'rechnungfdp.exe');
  });
}
