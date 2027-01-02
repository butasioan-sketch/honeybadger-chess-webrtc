// Spielprotokoll Version 2 (lib/online_protokoll.dart): zwei Seiten, die
// sich Nachrichten wie über die Leitung schicken (JSON hin und zurück).
import 'dart:convert';

import 'package:chess/chess.dart' as ch;
import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/online_protokoll.dart';

Map<String, dynamic> _leitung(Map<String, dynamic> m) =>
    jsonDecode(jsonEncode(m)) as Map<String, dynamic>;

/// Gastgeber (Weiß) und Gast (Schwarz) nach dem hallo-Abgleich.
({OnlinePartie w, OnlinePartie s}) _verbunden({String? fen}) {
  final w = OnlinePartie(
    amWhite: true,
    game: fen == null ? null : ch.Chess.fromFEN(fen),
  );
  final s = OnlinePartie(
    amWhite: false,
    game: fen == null ? null : ch.Chess.fromFEN(fen),
  );
  // Das hallo des Gastgebers kam beim Gast noch im Verbindungsbildschirm an
  // (verloren); das hallo des Gasts beantwortet der Gastgeber.
  final e1 = w.empfange(_leitung(s.hallo()));
  expect(e1.ereignis, Ereignis.peerBereit);
  final e2 = s.empfange(_leitung(e1.antwort!));
  expect(e2.ereignis, Ereignis.peerBereit);
  expect(e2.antwort, isNull, reason: 'Antwort auf Antwort: keine Schleife');
  return (w: w, s: s);
}

/// Zug von [von] nach [an] übertragen; liefert das Ereignis beim Empfänger.
Empfang _ziehe(
  OnlinePartie von,
  OnlinePartie an,
  String from,
  String to, {
  String? promo,
}) {
  final r = von.zug(from, to, promo: promo);
  expect(r, isNotNull, reason: '$from-$to muss erlaubt sein');
  return an.empfange(_leitung(r!.nachricht));
}

void main() {
  group('Version und Partie', () {
    test('hallo: beide bereit, Gast übernimmt die Partie-ID', () {
      final p = _verbunden();
      expect(p.w.status, PeerStatus.bereit);
      expect(p.s.status, PeerStatus.bereit);
      expect(p.s.partieId, p.w.partieId);
      expect(p.w.hallo()['v'], protokollVersion);
    });

    test('vor dem Abgleich darf niemand ziehen', () {
      final w = OnlinePartie(amWhite: true);
      expect(w.darfZiehen, isFalse);
      expect(w.zug('e2', 'e4'), isNull);
      expect(w.game.history, isEmpty);
    });

    for (final v in [1, 3, null]) {
      test('hallo mit Version $v: Gegenstelle gilt als veraltet', () {
        final w = OnlinePartie(amWhite: true);
        final e = w.empfange({
          't': 'hallo',
          'v': v,
          'partie': 'abc',
          'weiss': false,
        });
        expect(e.ereignis, Ereignis.peerVeraltet);
        expect(w.status, PeerStatus.veraltet);
        expect(w.zug('e2', 'e4'), isNull);
      });
    }

    test('alte App (Zug im Format v1) wird erkannt, Zug NICHT ausgeführt', () {
      final s = OnlinePartie(amWhite: false);
      final e = s.empfange({'t': 'move', 'from': 'e2', 'to': 'e4', 'ply': 1});
      expect(e.ereignis, Ereignis.peerVeraltet);
      expect(s.game.history, isEmpty);
      expect(s.game.get('e4'), isNull);
    });

    test('alte App schweigt: nach der Frist veraltet', () {
      final w = OnlinePartie(amWhite: true);
      w.fristAbgelaufen();
      expect(w.status, PeerStatus.veraltet);
      expect(w.darfZiehen, isFalse);
    });

    test('beide dieselbe Farbe: nicht spielen', () {
      final w = OnlinePartie(amWhite: true);
      final e = w.empfange(_leitung(OnlinePartie(amWhite: true).hallo()));
      expect(e.ereignis, Ereignis.peerVeraltet);
    });

    test('Nachricht einer anderen Partie wird ignoriert', () {
      final p = _verbunden();
      final fremd = _verbunden();
      final r = fremd.w.zug('e2', 'e4')!;
      final e = p.s.empfange(_leitung(r.nachricht));
      expect(e.ereignis, Ereignis.nichts);
      expect(p.s.game.history, isEmpty);
    });
  });

  group('Nummer und Stellungsabgleich', () {
    test('Nummern laufen fortlaufend, Stellungen bleiben gleich', () {
      final p = _verbunden();
      final zuege = [
        ['e2', 'e4'],
        ['e7', 'e5'],
        ['g1', 'f3'],
        ['b8', 'c6'],
      ];
      for (var i = 0; i < zuege.length; i++) {
        final von = i.isEven ? p.w : p.s;
        final an = i.isEven ? p.s : p.w;
        final r = von.zug(zuege[i][0], zuege[i][1])!;
        expect(r.nachricht['n'], i ~/ 2 + 1);
        expect(r.nachricht['ply'], i + 1);
        expect(
          an.empfange(_leitung(r.nachricht)).ereignis,
          Ereignis.zugAngewendet,
        );
        expect(an.game.fen, von.game.fen);
        expect(an.pruefsumme, von.pruefsumme);
      }
    });

    test('dieselbe Nachricht zweimal: zweites Mal ignoriert', () {
      final p = _verbunden();
      final r = p.w.zug('e2', 'e4')!;
      expect(
        p.s.empfange(_leitung(r.nachricht)).ereignis,
        Ereignis.zugAngewendet,
      );
      expect(p.s.empfange(_leitung(r.nachricht)).ereignis, Ereignis.nichts);
      expect(p.s.game.history.length, 1);
    });

    test('Lücke in der Nummer: Abweichung', () {
      final p = _verbunden();
      final r = p.w.zug('e2', 'e4')!;
      final m = _leitung(r.nachricht)..['n'] = 5;
      expect(p.s.empfange(m).ereignis, Ereignis.abweichung);
      expect(p.s.beendet, isTrue);
    });

    test('falsche Prüfsumme: Abweichung', () {
      final p = _verbunden();
      final r = p.w.zug('e2', 'e4')!;
      final m = _leitung(r.nachricht)..['fen'] = '00000000';
      expect(p.s.empfange(m).ereignis, Ereignis.abweichung);
    });

    test('Prüfsumme = FNV-1a 32 Bit (gleich in App und Browser)', () {
      // Referenz: Math.imul-Rechnung in Node (exakte 32-Bit-Arithmetik).
      expect(
        stellungsPruefsumme(
          'rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1',
        ),
        'a353a7cb',
      );
      expect(stellungsPruefsumme(''), '811c9dc5');
    });

    test('ungültiges Feld (z9) wird abgelehnt, kein Absturz', () {
      final p = _verbunden();
      final r = p.w.zug('e2', 'e4')!;
      final m = _leitung(r.nachricht)..['from'] = 'z9';
      expect(p.s.empfange(m).ereignis, Ereignis.abweichung);
      expect(p.s.game.history, isEmpty);
    });

    test('Prüfsumme hängt an der ganzen Stellung', () {
      expect(stellungsPruefsumme(ch.Chess().fen), hasLength(8));
      expect(
        stellungsPruefsumme(ch.Chess().fen),
        isNot(stellungsPruefsumme((ch.Chess()..move('e4')).fen)),
      );
    });

    test('Zug der falschen Farbe: Abweichung', () {
      final p = _verbunden();
      final r = p.w.zug('e2', 'e4')!;
      final m = _leitung(r.nachricht)
        ..['from'] = 'e7'
        ..['to'] = 'e5';
      expect(p.s.empfange(m).ereignis, Ereignis.abweichung);
    });
  });

  group('Bauernumwandlung', () {
    const fenWeiss = '7k/4P3/8/8/8/8/8/K7 w - - 0 1';
    const typen = {
      'q': ch.Chess.QUEEN,
      'r': ch.Chess.ROOK,
      'b': ch.Chess.BISHOP,
      'n': ch.Chess.KNIGHT,
    };
    for (final e in typen.entries) {
      test('Weiß wandelt in ${e.key} um, beide Bretter gleich', () {
        final p = _verbunden(fen: fenWeiss);
        final r = p.w.zug('e7', 'e8', promo: e.key)!;
        expect(r.nachricht['promo'], e.key);
        expect(
          p.s.empfange(_leitung(r.nachricht)).ereignis,
          Ereignis.zugAngewendet,
        );
        for (final seite in [p.w, p.s]) {
          final f = seite.game.get('e8')!;
          expect(f.type, e.value);
          expect(f.color, ch.Chess.WHITE);
        }
      });
    }

    test('Schwarz wandelt in einen Springer um', () {
      final p = _verbunden(fen: 'k7/8/8/8/8/8/3p4/7K b - - 0 1');
      final r = p.s.zug('d2', 'd1', promo: 'n')!;
      expect(
        p.w.empfange(_leitung(r.nachricht)).ereignis,
        Ereignis.zugAngewendet,
      );
      expect(p.w.game.get('d1')!.type, ch.Chess.KNIGHT);
      expect(p.w.game.get('d1')!.color, ch.Chess.BLACK);
    });

    test('Umwandlung ohne Figurangabe: Abweichung statt Dame', () {
      final p = _verbunden(fen: fenWeiss);
      final r = p.w.zug('e7', 'e8', promo: 'n')!;
      final m = _leitung(r.nachricht)..remove('promo');
      expect(p.s.empfange(m).ereignis, Ereignis.abweichung);
    });

    test('unzulässige Figur (König) wird abgelehnt', () {
      final p = _verbunden(fen: fenWeiss);
      expect(p.w.zug('e7', 'e8', promo: 'k'), isNull);
      final r = p.w.zug('e7', 'e8', promo: 'q')!;
      final m = _leitung(r.nachricht)..['promo'] = 'k';
      expect(p.s.empfange(m).ereignis, Ereignis.abweichung);
    });
  });

  group('Remis', () {
    test('Angebot angenommen: beide beendet', () {
      final p = _verbunden();
      final angebot = p.w.remisAnbieten()!;
      expect(p.w.darfZiehen, isFalse, reason: 'Anbieter wartet auf Antwort');
      expect(p.s.empfange(_leitung(angebot)).ereignis, Ereignis.remisAngeboten);
      final ja = p.s.remisAntworten(true)!;
      expect(p.s.beendet, isTrue);
      expect(p.w.empfange(_leitung(ja)).ereignis, Ereignis.remisAngenommen);
      expect(p.w.beendet, isTrue);
    });

    test('Angebot abgelehnt: Partie läuft weiter', () {
      final p = _verbunden();
      p.s.empfange(_leitung(p.w.remisAnbieten()!));
      final nein = p.s.remisAntworten(false)!;
      expect(p.w.empfange(_leitung(nein)).ereignis, Ereignis.remisAbgelehnt);
      expect(p.w.beendet || p.s.beendet, isFalse);
      expect(p.w.darfZiehen, isTrue);
      expect(_ziehe(p.w, p.s, 'e2', 'e4').ereignis, Ereignis.zugAngewendet);
    });

    test('durch einen Zug überholtes Angebot gilt nicht mehr', () {
      final p = _verbunden();
      // Schwarz bietet an, während Weiß (ohne es zu sehen) zieht.
      final angebot = p.s.remisAnbieten()!;
      final zug = p.w.zug('e2', 'e4')!;
      expect(p.w.empfange(_leitung(angebot)).ereignis, Ereignis.nichts);
      expect(
        p.s.empfange(_leitung(zug.nachricht)).ereignis,
        Ereignis.zugAngewendet,
      );
      expect(p.s.eigenesRemisAngebot, isNull);
      expect(p.w.remisAntworten(true), isNull);
      expect(p.w.beendet || p.s.beendet, isFalse);
    });

    test('Remis-Angebot gekreuzt mit Rücknahme-Bitte: beide abgelehnt', () {
      final p = _verbunden();
      _ziehe(p.w, p.s, 'e2', 'e4');
      final bitte = p.w.ruecknahmeBitten()!;
      final angebot = p.s.remisAnbieten()!;
      expect(p.w.remisAnbieten(), isNull, reason: 'nicht beides zugleich');
      final aufAngebot = p.w.empfange(_leitung(angebot));
      final aufBitte = p.s.empfange(_leitung(bitte));
      expect(aufAngebot.antwort!['art'], 'nein');
      expect(aufBitte.antwort!['art'], 'nein');
      expect(
        p.s.empfange(_leitung(aufAngebot.antwort!)).ereignis,
        Ereignis.remisAbgelehnt,
      );
      expect(
        p.w.empfange(_leitung(aufBitte.antwort!)).ereignis,
        Ereignis.ruecknahmeAbgelehnt,
      );
      expect(p.w.beendet || p.s.beendet, isFalse);
      expect(p.w.game.fen, p.s.game.fen);
      expect(p.s.darfZiehen, isTrue);
    });

    test('beide bieten gleichzeitig an: Remis auf beiden Seiten', () {
      final p = _verbunden();
      final a = p.w.remisAnbieten()!;
      final b = p.s.remisAnbieten()!;
      expect(p.s.empfange(_leitung(a)).ereignis, Ereignis.remisAngenommen);
      expect(p.w.empfange(_leitung(b)).ereignis, Ereignis.remisAngenommen);
      expect(p.w.beendet && p.s.beendet, isTrue);
    });
  });

  group('Zugrücknahme', () {
    test('mit Zustimmung: eigener letzter Zug zurück, Bretter gleich', () {
      final p = _verbunden();
      _ziehe(p.w, p.s, 'e2', 'e4');
      _ziehe(p.s, p.w, 'e7', 'e5');
      _ziehe(p.w, p.s, 'g1', 'f3');
      final bitte = p.w.ruecknahmeBitten()!;
      expect(p.w.darfZiehen, isFalse);
      expect(p.w.game.history.length, 3, reason: 'ohne Zustimmung nichts');
      expect(
        p.s.empfange(_leitung(bitte)).ereignis,
        Ereignis.ruecknahmeErbeten,
      );
      final ja = p.s.ruecknahmeAntworten(true)!;
      expect(ja['zurueck'], 1);
      expect(
        p.w.empfange(_leitung(ja)).ereignis,
        Ereignis.ruecknahmeAngenommen,
      );
      expect(p.w.game.history.length, 2);
      expect(p.w.game.fen, p.s.game.fen);
      expect(p.w.darfZiehen, isTrue, reason: 'Weiß zieht neu');
      expect(_ziehe(p.w, p.s, 'b1', 'c3').ereignis, Ereignis.zugAngewendet);
    });

    test('am eigenen Zug: eigener Zug und Antwort (2 Halbzüge) zurück', () {
      final p = _verbunden();
      _ziehe(p.w, p.s, 'e2', 'e4');
      _ziehe(p.s, p.w, 'e7', 'e5');
      _ziehe(p.w, p.s, 'g1', 'f3');
      // Schwarz ist am Zug und will e5 zurück: e5 und Sf3 werden genommen.
      final bitte = p.s.ruecknahmeBitten()!;
      p.w.empfange(_leitung(bitte));
      final ja = p.w.ruecknahmeAntworten(true)!;
      expect(ja['zurueck'], 2);
      expect(
        p.s.empfange(_leitung(ja)).ereignis,
        Ereignis.ruecknahmeAngenommen,
      );
      expect(p.s.game.history.length, 1);
      expect(p.s.game.fen, p.w.game.fen);
      expect(p.s.amZug, isTrue);
    });

    test('ohne Zustimmung: nichts ändert sich', () {
      final p = _verbunden();
      _ziehe(p.w, p.s, 'e2', 'e4');
      final vorher = p.w.game.fen;
      final bitte = p.w.ruecknahmeBitten()!;
      p.s.empfange(_leitung(bitte));
      final nein = p.s.ruecknahmeAntworten(false)!;
      expect(
        p.w.empfange(_leitung(nein)).ereignis,
        Ereignis.ruecknahmeAbgelehnt,
      );
      expect(p.w.game.fen, vorher);
      expect(p.s.game.fen, vorher);
      expect(p.w.eigeneRuecknahmeBitte, isNull);
    });

    test('Zustimmung ohne Bitte (gefälscht): Abweichung, Brett bleibt', () {
      final p = _verbunden();
      _ziehe(p.w, p.s, 'e2', 'e4');
      final vorher = p.w.game.fen;
      final e = p.w.empfange({
        't': 'ruecknahme',
        'art': 'ja',
        'ply': 1,
        'zurueck': 1,
        'fen': 'x',
        'v': protokollVersion,
        'partie': p.w.partieId,
        'n': 1,
      });
      expect(e.ereignis, Ereignis.abweichung);
      expect(p.w.game.fen, vorher);
    });

    test('ohne eigenen Zug kann man nicht um Rücknahme bitten', () {
      final p = _verbunden();
      expect(p.w.ruecknahmeBitten(), isNull);
      _ziehe(p.w, p.s, 'e2', 'e4');
      // Schwarz hat noch nicht gezogen.
      expect(p.s.ruecknahmeBitten(), isNull);
    });

    test('überholte Bitte wird automatisch abgelehnt', () {
      final p = _verbunden();
      _ziehe(p.w, p.s, 'e2', 'e4');
      final bitte = p.w.ruecknahmeBitten()!;
      // Schwarz zieht, bevor die Bitte ankommt.
      final zug = p.s.zug('e7', 'e5')!;
      final e = p.s.empfange(_leitung(bitte));
      expect(e.ereignis, Ereignis.nichts);
      expect(e.antwort!['art'], 'nein');
      p.w.empfange(_leitung(zug.nachricht));
      expect(p.w.eigeneRuecknahmeBitte, isNull);
      expect(p.w.empfange(_leitung(e.antwort!)).ereignis, Ereignis.nichts);
      expect(p.w.game.fen, p.s.game.fen);
    });
  });

  group('Aufgeben', () {
    test('Aufgabe beendet beide Seiten, danach keine Züge', () {
      final p = _verbunden();
      _ziehe(p.w, p.s, 'e2', 'e4');
      final m = p.s.aufgeben()!;
      expect(p.s.beendet, isTrue);
      expect(p.s.zug('e7', 'e5'), isNull);
      expect(p.w.empfange(_leitung(m)).ereignis, Ereignis.gegnerAufgegeben);
      expect(p.w.beendet, isTrue);
      expect(p.w.zug('d2', 'd4'), isNull);
    });

    test('Aufgabe einer alten App (ohne Version) gilt', () {
      final w = OnlinePartie(amWhite: true);
      expect(w.empfange({'t': 'resign'}).ereignis, Ereignis.gegnerAufgegeben);
    });
  });
}
