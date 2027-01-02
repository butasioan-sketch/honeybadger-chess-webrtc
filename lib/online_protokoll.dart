/// Spielprotokoll der Online-Partie (Version 2), ohne Oberfläche testbar.
///
/// Läuft INNERHALB der verschlüsselten Leitung ([SichereLeitung]); die
/// Verschlüsselung und der Verbindungsaufbau bleiben unverändert. Dieses
/// Protokoll legt nur fest, welche Nachrichten die beiden Apps sich in der
/// Leitung schicken:
///
/// * `hallo` – erste Nachricht beider Seiten: Protokollversion, Partie-ID.
///   Wer ein `hallo` bekommt, antwortet einmal mit `hallo` + `antwort: true`.
///   So klappt der Abgleich auch, wenn das erste `hallo` einer Seite noch
///   beim Verbindungsbildschirm der anderen ankam.
/// * `zug` – Zug mit fortlaufender Nummer `n`, Halbzug `ply`, gewählter
///   Umwandlungsfigur `promo` und der Prüfsumme der Stellung danach `fen`.
/// * `remis` (angebot/ja/nein), `ruecknahme` (bitte/ja/nein), `resign`.
///
/// Alte Apps (Version 1) kennen nur `move` und `resign` und schicken kein
/// `hallo`. Sie werden erkannt ([PeerStatus.veraltet]); dann zieht niemand,
/// und die Oberfläche bittet beide, die App zu aktualisieren. Eine alte App
/// würde eine Unterverwandlung sonst als Dame lesen.
library;

import 'dart:math';

import 'package:chess/chess.dart' as ch;

import 'move_codec.dart';

/// Aktuelle Version des Spielprotokolls.
const int protokollVersion = 2;

/// So lange wartet die App auf das `hallo` der Gegenseite, dann gilt sie
/// als alte Version.
const Duration halloFrist = Duration(seconds: 10);

/// Prüfsumme einer Stellung (FNV-1a, 32 Bit, hex) für den Stellungsabgleich.
/// Kein Sicherheitsmerkmal – die Echtheit sichert die Verschlüsselung. Sie
/// zeigt nur, ob beide Bretter nach einem Zug noch gleich stehen.
String stellungsPruefsumme(String fen) {
  var h = 0x811c9dc5;
  for (final c in fen.codeUnits) {
    h ^= c;
    // h * 16777619 mod 2^32, zerlegt (16777619 = 2^24 + 0x193), damit auch
    // der JavaScript-Webbuild exakt rechnet (Zahlen bleiben unter 2^53).
    h = (h * 0x193 + (h & 0xff) * 0x1000000) % 0x100000000;
  }
  return h.toRadixString(16).padLeft(8, '0');
}

enum PeerStatus { unbekannt, bereit, veraltet }

/// Was eine empfangene Nachricht bewirkt hat – die Oberfläche reagiert.
enum Ereignis {
  nichts,
  peerBereit,
  peerVeraltet,
  zugAngewendet,
  abweichung,
  remisAngeboten,
  remisAngenommen,
  remisAbgelehnt,
  ruecknahmeErbeten,
  ruecknahmeAngenommen,
  ruecknahmeAbgelehnt,
  gegnerAufgegeben,
}

/// Ergebnis von [OnlinePartie.empfange]: Ereignis, ggf. angewendeter Zug und
/// ggf. eine Nachricht, die sofort zurückgeschickt werden soll.
class Empfang {
  final Ereignis ereignis;
  final ch.Move? zug;
  final Map<String, dynamic>? antwort;
  const Empfang(this.ereignis, {this.zug, this.antwort});
}

const _umwandlungen = {'q', 'r', 'b', 'n'};
final RegExp _feld = RegExp(r'^[a-h][1-8]$');

String _zufallsId() {
  final r = Random.secure();
  return List.generate(
    8,
    (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
}

/// Zustand einer Online-Partie auf einer Seite.
class OnlinePartie {
  final ch.Chess game;
  final bool amWhite;

  /// Partie-ID: der Gastgeber (Weiß) legt sie fest, der Gast übernimmt sie
  /// aus dem `hallo` des Gastgebers.
  String partieId;

  PeerStatus status = PeerStatus.unbekannt;
  bool beendet = false;

  int _meineNr = 0;
  int _peerNr = 0;

  /// Halbzug, zu dem ein Angebot/eine Bitte gilt (null = keins offen).
  int? eigenesRemisAngebot;
  int? gegnerRemisAngebot;
  int? eigeneRuecknahmeBitte;
  int? gegnerRuecknahmeBitte;

  OnlinePartie({required this.amWhite, ch.Chess? game, String? partieId})
    : game = game ?? ch.Chess(),
      partieId = partieId ?? _zufallsId();

  ch.Color get _meineFarbe => amWhite ? ch.Chess.WHITE : ch.Chess.BLACK;
  ch.Color get _gegnerFarbe => amWhite ? ch.Chess.BLACK : ch.Chess.WHITE;
  int get _ply => game.history.length;
  bool get amZug => game.turn == _meineFarbe;
  String get pruefsumme => stellungsPruefsumme(game.fen);

  /// Darf ich gerade ziehen? (Protokoll bereit, am Zug, nichts offen.)
  bool get darfZiehen =>
      status == PeerStatus.bereit &&
      !beendet &&
      !game.game_over &&
      amZug &&
      eigeneRuecknahmeBitte == null &&
      eigenesRemisAngebot == null;

  bool get laeuft => status == PeerStatus.bereit && !beendet && !game.game_over;

  /// Wie viele Halbzüge eine Rücknahme für [farbe] zurücknimmt: den
  /// letzten eigenen Zug und ggf. den Antwortzug des Gegners danach.
  int _ruecknahmeZahl(ch.Color farbe) => game.turn == farbe ? 2 : 1;

  /// Remis-Angebot und Rücknahme-Bitte schließen sich aus, damit nie eine
  /// Seite Remis und die andere eine Rücknahme annimmt.
  bool kannRuecknahmeBitten() =>
      laeuft &&
      eigeneRuecknahmeBitte == null &&
      gegnerRuecknahmeBitte == null &&
      eigenesRemisAngebot == null &&
      gegnerRemisAngebot == null &&
      _ply >= _ruecknahmeZahl(_meineFarbe);

  bool kannRemisAnbieten() =>
      laeuft &&
      eigenesRemisAngebot == null &&
      eigeneRuecknahmeBitte == null &&
      gegnerRuecknahmeBitte == null;

  Map<String, dynamic> _nummeriert(Map<String, dynamic> m) => {
    ...m,
    'v': protokollVersion,
    'partie': partieId,
    'n': ++_meineNr,
  };

  // ------------------------------------------------------------- Senden

  Map<String, dynamic> hallo({bool antwort = false}) => {
    't': 'hallo',
    'v': protokollVersion,
    'partie': partieId,
    'weiss': amWhite,
    'antwort': antwort,
  };

  /// Alte Gegenstelle, weil innerhalb von [halloFrist] kein `hallo` kam.
  void fristAbgelaufen() {
    if (status == PeerStatus.unbekannt) status = PeerStatus.veraltet;
  }

  /// Führt einen eigenen Zug aus und liefert die Nachricht dafür – oder
  /// `null`, wenn der Zug jetzt nicht erlaubt ist.
  ({ch.Move zug, Map<String, dynamic> nachricht})? zug(
    String from,
    String to, {
    String? promo,
  }) {
    if (!darfZiehen) return null;
    if (promo != null && !_umwandlungen.contains(promo)) return null;
    final piece = game.get(from);
    if (piece == null || piece.color != _meineFarbe) return null;
    final m = resolveMove(game, from, to, promotion: promo);
    if (m == null) return null;
    game.move(m);
    gegnerRemisAngebot = null;
    gegnerRuecknahmeBitte = null;
    return (
      zug: m,
      nachricht: _nummeriert({
        't': 'zug',
        'from': from,
        'to': to,
        'ply': _ply,
        if (m.promotion != null) 'promo': m.promotion!.name,
        'fen': pruefsumme,
      }),
    );
  }

  Map<String, dynamic>? remisAnbieten() {
    if (!kannRemisAnbieten()) return null;
    // Hat der Gegner schon angeboten, ist das eigene Angebot die Annahme.
    if (gegnerRemisAngebot == _ply) return remisAntworten(true);
    eigenesRemisAngebot = _ply;
    return _nummeriert({'t': 'remis', 'art': 'angebot', 'ply': _ply});
  }

  /// Antwort auf ein Remis-Angebot; `null`, wenn es nicht mehr gilt.
  Map<String, dynamic>? remisAntworten(bool ja) {
    if (gegnerRemisAngebot != _ply || !laeuft) {
      gegnerRemisAngebot = null;
      return null;
    }
    gegnerRemisAngebot = null;
    if (ja) beendet = true;
    return _nummeriert({'t': 'remis', 'art': ja ? 'ja' : 'nein', 'ply': _ply});
  }

  Map<String, dynamic>? ruecknahmeBitten() {
    if (!kannRuecknahmeBitten()) return null;
    eigeneRuecknahmeBitte = _ply;
    return _nummeriert({'t': 'ruecknahme', 'art': 'bitte', 'ply': _ply});
  }

  /// Antwort auf eine Rücknahme-Bitte. Bei Zustimmung werden die Züge hier
  /// sofort zurückgenommen. `null`, wenn die Bitte nicht mehr gilt.
  Map<String, dynamic>? ruecknahmeAntworten(bool ja) {
    final p = gegnerRuecknahmeBitte;
    gegnerRuecknahmeBitte = null;
    if (p == null || p != _ply || !laeuft) return null;
    if (!ja) {
      return _nummeriert({'t': 'ruecknahme', 'art': 'nein', 'ply': p});
    }
    final k = _ruecknahmeZahl(_gegnerFarbe);
    for (var i = 0; i < k; i++) {
      game.undo();
    }
    eigenesRemisAngebot = null;
    return _nummeriert({
      't': 'ruecknahme',
      'art': 'ja',
      'ply': p,
      'zurueck': k,
      'fen': pruefsumme,
    });
  }

  Map<String, dynamic>? aufgeben() {
    if (beendet) return null;
    beendet = true;
    return _nummeriert({'t': 'resign'});
  }

  // ----------------------------------------------------------- Empfangen

  Empfang empfange(Map<String, dynamic> m) {
    final t = m['t'];
    if (t == 'hallo') return _hallo(m);
    // Zug im alten Format (Version 1): Gegenstelle ist veraltet. Der Zug
    // wird NICHT ausgeführt.
    if (t == 'move') return _veraltet();
    if (t == 'resign' && m['v'] == null) {
      // Aufgabe einer alten App: eindeutig, deshalb gültig.
      if (beendet) return const Empfang(Ereignis.nichts);
      beendet = true;
      return const Empfang(Ereignis.gegnerAufgegeben);
    }
    if (t != 'zug' && t != 'remis' && t != 'ruecknahme' && t != 'resign') {
      return const Empfang(Ereignis.nichts); // z. B. Raum-Nachrichten
    }
    if (status != PeerStatus.bereit || beendet) {
      return const Empfang(Ereignis.nichts);
    }
    if (m['partie'] != partieId) return const Empfang(Ereignis.nichts);
    final n = m['n'];
    if (n is! int) return const Empfang(Ereignis.nichts);
    if (n <= _peerNr) return const Empfang(Ereignis.nichts); // Wiederholung
    if (n != _peerNr + 1) return _abweichung();
    _peerNr = n;
    switch (t) {
      case 'zug':
        return _zugEmpfangen(m);
      case 'remis':
        return _remisEmpfangen(m);
      case 'ruecknahme':
        return _ruecknahmeEmpfangen(m);
      default: // resign
        beendet = true;
        return const Empfang(Ereignis.gegnerAufgegeben);
    }
  }

  Empfang _veraltet() {
    if (status == PeerStatus.bereit) return _abweichung();
    status = PeerStatus.veraltet;
    return const Empfang(Ereignis.peerVeraltet);
  }

  Empfang _abweichung() {
    beendet = true;
    return const Empfang(Ereignis.abweichung);
  }

  Empfang _hallo(Map<String, dynamic> m) {
    final v = m['v'];
    final partie = m['partie'];
    final weiss = m['weiss'];
    if (v != protokollVersion || partie is! String || partie.isEmpty) {
      return _veraltet();
    }
    // Beide Seiten dieselbe Farbe: falsch verdrahtet, nicht spielen.
    if (weiss is bool && weiss == amWhite) return _veraltet();
    final fragt = m['antwort'] != true;
    if (status == PeerStatus.bereit ||
        (status == PeerStatus.veraltet && (_ply != 0 || _meineNr != 0))) {
      // Schon abgeglichen – oder nach Fristablauf ist schon etwas passiert:
      // dann gilt ein spätes hallo nicht mehr, nur höflich antworten.
      return Empfang(
        Ereignis.nichts,
        antwort: fragt ? hallo(antwort: true) : null,
      );
    }
    if (!amWhite) partieId = partie; // Gast übernimmt die ID des Gastgebers
    status = PeerStatus.bereit;
    return Empfang(
      Ereignis.peerBereit,
      antwort: fragt ? hallo(antwort: true) : null,
    );
  }

  Empfang _zugEmpfangen(Map<String, dynamic> m) {
    final from = m['from'], to = m['to'], ply = m['ply'];
    final promo = m['promo'], fen = m['fen'];
    if (from is! String ||
        to is! String ||
        !_feld.hasMatch(from) ||
        !_feld.hasMatch(to) ||
        ply is! int ||
        fen is! String ||
        (promo != null &&
            (promo is! String || !_umwandlungen.contains(promo)))) {
      return _abweichung();
    }
    if (!canAcceptRemoteMove(
      game: game,
      amWhite: amWhite,
      gameEnded: beendet,
      ply: ply,
    )) {
      return _abweichung();
    }
    final piece = game.get(from);
    if (piece == null || piece.color != _gegnerFarbe) return _abweichung();
    final zug = resolveMove(game, from, to, promotion: promo as String?);
    if (zug == null) return _abweichung();
    // Eine Umwandlung ohne Angabe der Figur ist nicht eindeutig.
    if (zug.promotion != null && promo == null) return _abweichung();
    game.move(zug);
    if (pruefsumme != fen) return _abweichung();
    eigenesRemisAngebot = null;
    eigeneRuecknahmeBitte = null;
    gegnerRemisAngebot = null;
    gegnerRuecknahmeBitte = null;
    return Empfang(Ereignis.zugAngewendet, zug: zug);
  }

  Empfang _remisEmpfangen(Map<String, dynamic> m) {
    final art = m['art'], ply = m['ply'];
    if (ply is! int) return const Empfang(Ereignis.nichts);
    switch (art) {
      case 'angebot':
        if (ply != _ply) return const Empfang(Ereignis.nichts); // veraltet
        if (eigeneRuecknahmeBitte != null || gegnerRuecknahmeBitte != null) {
          // Gekreuzt mit einer Rücknahme-Bitte: ablehnen, damit der
          // Anbieter nicht wartet und nie beides angenommen wird.
          return Empfang(
            Ereignis.nichts,
            antwort: _nummeriert({'t': 'remis', 'art': 'nein', 'ply': ply}),
          );
        }
        if (eigenesRemisAngebot == _ply) {
          // Beide haben gleichzeitig angeboten: beide wollen Remis.
          eigenesRemisAngebot = null;
          beendet = true;
          return const Empfang(Ereignis.remisAngenommen);
        }
        gegnerRemisAngebot = _ply;
        return const Empfang(Ereignis.remisAngeboten);
      case 'ja':
        if (eigenesRemisAngebot != ply || ply != _ply) {
          return _abweichung();
        }
        eigenesRemisAngebot = null;
        beendet = true;
        return const Empfang(Ereignis.remisAngenommen);
      case 'nein':
        if (eigenesRemisAngebot != ply) return const Empfang(Ereignis.nichts);
        eigenesRemisAngebot = null;
        return const Empfang(Ereignis.remisAbgelehnt);
    }
    return const Empfang(Ereignis.nichts);
  }

  Empfang _ruecknahmeEmpfangen(Map<String, dynamic> m) {
    final art = m['art'], ply = m['ply'];
    if (ply is! int) return const Empfang(Ereignis.nichts);
    switch (art) {
      case 'bitte':
        // Nicht mehr aktuell, selbst gerade gebeten oder nichts zum
        // Zurücknehmen: automatisch ablehnen.
        if (ply != _ply ||
            eigeneRuecknahmeBitte != null ||
            eigenesRemisAngebot != null ||
            gegnerRemisAngebot != null ||
            _ply < _ruecknahmeZahl(_gegnerFarbe)) {
          return Empfang(
            Ereignis.nichts,
            antwort: _nummeriert({
              't': 'ruecknahme',
              'art': 'nein',
              'ply': ply,
            }),
          );
        }
        gegnerRuecknahmeBitte = _ply;
        return const Empfang(Ereignis.ruecknahmeErbeten);
      case 'ja':
        final zurueck = m['zurueck'], fen = m['fen'];
        final k = _ruecknahmeZahl(_meineFarbe);
        if (eigeneRuecknahmeBitte != ply || ply != _ply || zurueck != k) {
          return _abweichung();
        }
        for (var i = 0; i < k; i++) {
          game.undo();
        }
        eigeneRuecknahmeBitte = null;
        eigenesRemisAngebot = null;
        if (pruefsumme != fen) return _abweichung();
        return const Empfang(Ereignis.ruecknahmeAngenommen);
      case 'nein':
        if (eigeneRuecknahmeBitte != ply) {
          return const Empfang(Ereignis.nichts);
        }
        eigeneRuecknahmeBitte = null;
        return const Empfang(Ereignis.ruecknahmeAbgelehnt);
    }
    return const Empfang(Ereignis.nichts);
  }
}
