import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

/// Eine Nachricht im privaten Raum: Text oder Datei.
class RaumNachricht {
  final String id;
  final bool vonMir;
  final DateTime zeit;
  final String? text;

  // Datei (wenn [istDatei]).
  final String? dateiName;
  final String? mime;
  final int groesse;
  Uint8List? daten;
  int uebertragen = 0;

  bool angekommen = false; // Gegenseite hat bestätigt
  bool angekuendigt = false; // Datei-Ankündigung ist raus

  /// Eigene Datei fertig übertragen oder fremde fertig empfangen – erst dann
  /// darf der Inhalt bei Speichermangel freigegeben werden.
  bool get fertigGesendet =>
      vonMir ? angekommen || fehler != null : daten != null;
  String? fehler;

  RaumNachricht({
    required this.id,
    required this.vonMir,
    required this.zeit,
    this.text,
    this.dateiName,
    this.mime,
    this.groesse = 0,
    this.daten,
  });

  bool get istDatei => dateiName != null;
  bool get fertig => !istDatei || daten != null;
  double get fortschritt =>
      groesse == 0 ? 1 : (uebertragen / groesse).clamp(0, 1).toDouble();
  bool get istBild => (mime ?? '').startsWith('image/');
  bool get istAudio => (mime ?? '').startsWith('audio/');
  bool get istVideo => (mime ?? '').startsWith('video/');
}

/// Privater Raum: Textnachrichten und Dateien über die verschlüsselte
/// Leitung. Nichts liegt auf einem Server; alles lebt nur im Arbeitsspeicher
/// der beiden Geräte, solange der Raum offen ist.
///
/// Protokoll (jede Zeile ein verschlüsseltes JSON-Objekt):
///   {t:chat, id, text}                Text
///   {t:ack, id}                       angekommen (Text oder fertige Datei)
///   {t:datei, id, name, mime, groesse, teile, sha}   Datei-Ankündigung
///   {t:teil, id, i, d}                Teil i (Base64), streng der Reihe nach
///   {t:fertig, id}                    alle Teile gesendet
///   {t:abbruch, id}                   Sender bricht ab
/// Der Empfänger prüft Reihenfolge, Größe und am Ende SHA-256 – eine
/// veränderte oder unvollständige Datei wird verworfen.
class RaumDienst extends ChangeNotifier {
  final Future<void> Function(Map<String, dynamic>) _sende;
  StreamSubscription<Map<String, dynamic>>? _abo;

  static const int maxTextLaenge = 4000;
  static const int maxDateiGroesse = 100 * 1024 * 1024; // 100 MiB
  static const int teilGroesse = 48 * 1024;
  static const int maxGleichzeitigEingehend = 3;

  /// Höchstens so viele Nachrichten im Verlauf; ältere fallen heraus.
  static const int maxNachrichten = 1000;

  /// Höchstens so viele Datei-Bytes im Arbeitsspeicher (fertige + laufende).
  /// Darüber werden die Inhalte der ältesten Dateien freigegeben – die Zeile
  /// bleibt mit Hinweis stehen.
  static const int maxSpeicher = 300 * 1024 * 1024;

  /// Kommt so lange kein Teil einer Datei, wird der Empfang abgebrochen.
  static const Duration empfangsPause = Duration(seconds: 60);

  final List<RaumNachricht> nachrichten = [];
  final Map<String, _Eingang> _eingaenge = {};
  final Set<String> _abgebrochen = {};
  int ungelesen = 0;
  bool sichtbar = false;

  /// Verbindung zum Gegenüber ist weg (vom Spielbildschirm gemeldet).
  bool getrennt = false;

  void trennen() {
    if (getrennt) return;
    getrennt = true;
    notifyListeners();
  }

  RaumDienst({
    required Stream<Map<String, dynamic>> eingang,
    required Future<void> Function(Map<String, dynamic>) sende,
  }) : _sende = sende {
    _abo = eingang.listen(_verarbeite);
  }

  static final _zufall = Random.secure();
  static String neueId() =>
      List.generate(16, (_) => _zufall.nextInt(16).toRadixString(16)).join();

  /// Bereinigt einen Dateinamen: nur der letzte Pfadteil, keine
  /// Steuerzeichen, höchstens 120 Zeichen.
  static String sichererName(String roh) {
    var n = roh.split(RegExp(r'[\\/]')).last;
    // Unsichtbare Richtungszeichen entfernen: sonst kann „rechnung[RLO]fdp.exe“
    // als „rechnungexe.pdf“ erscheinen.
    n = n.replaceAll(
      RegExp('[\u200E\u200F\u061C\u202A-\u202E\u2066-\u2069]'),
      '',
    );
    n = n.replaceAll(RegExp(r'[\x00-\x1F\x7F<>:"|?*]'), '_').trim();
    if (n.isEmpty || n == '.' || n == '..') n = 'datei';
    return n.length > 120 ? n.substring(n.length - 120) : n;
  }

  void gelesen() {
    if (ungelesen == 0) return;
    ungelesen = 0;
    notifyListeners();
  }

  RaumNachricht? _finde(String id) {
    for (final n in nachrichten) {
      if (n.id == id) return n;
    }
    return null;
  }

  void _neu(RaumNachricht n) {
    nachrichten.add(n);
    // Älteste abgeschlossene Einträge fallen heraus – nie laufende
    // Übertragungen, sonst gingen Bestätigungen ins Leere.
    var i = 0;
    while (nachrichten.length > maxNachrichten && i < nachrichten.length) {
      final alt = nachrichten[i];
      final laeuft =
          _eingaenge.containsKey(alt.id) ||
          (alt.vonMir && !alt.angekommen && alt.fehler == null);
      if (laeuft) {
        i++;
      } else {
        nachrichten.removeAt(i);
      }
    }
    if (!n.vonMir && !sichtbar) ungelesen++;
    _speicherBegrenzen();
    notifyListeners();
  }

  int get _speicherBelegt {
    var s = 0;
    for (final n in nachrichten) {
      s += n.daten?.length ?? 0;
    }
    for (final e in _eingaenge.values) {
      s += e.nachricht.groesse;
    }
    return s;
  }

  /// Gibt die Inhalte der ältesten fertigen Dateien frei, bis der Speicher
  /// unter [maxSpeicher] liegt.
  void _speicherBegrenzen({int zusaetzlich = 0}) {
    var belegt = _speicherBelegt + zusaetzlich;
    for (final n in nachrichten) {
      if (belegt <= maxSpeicher) break;
      final d = n.daten;
      if (d == null || !n.fertigGesendet) continue;
      belegt -= d.length;
      n.daten = null;
      n.fehler = 'Aus dem Speicher entfernt (zu viele Dateien)';
    }
  }

  // ---------------------------------------------------------------- Senden

  Future<void> sendeText(String text) async {
    final t = text.trim();
    if (t.isEmpty) return;
    if (t.length > maxTextLaenge) {
      throw ArgumentError('Höchstens $maxTextLaenge Zeichen.');
    }
    final n = RaumNachricht(
      id: neueId(),
      vonMir: true,
      zeit: DateTime.now(),
      text: t,
    );
    _neu(n);
    try {
      await _sende({'t': 'chat', 'id': n.id, 'text': t});
    } catch (_) {
      n.fehler = 'Nicht gesendet';
      notifyListeners();
    }
  }

  Future<void> sendeDatei(String name, String mime, Uint8List daten) async {
    if (daten.length > maxDateiGroesse) {
      throw ArgumentError('Höchstens 100 MB pro Datei.');
    }
    _speicherBegrenzen(zusaetzlich: daten.length);
    if (_speicherBelegt + daten.length > maxSpeicher) {
      throw ArgumentError(
        'Gerade laufen zu viele Dateien – bitte warten, bis sie angekommen sind.',
      );
    }
    final n = RaumNachricht(
      id: neueId(),
      vonMir: true,
      zeit: DateTime.now(),
      dateiName: sichererName(name),
      mime: mime,
      groesse: daten.length,
      daten: daten,
    );
    _neu(n);
    final teile = (daten.length / teilGroesse).ceil();
    try {
      final sha = await Sha256().hash(daten);
      if (_abgebrochen.contains(n.id)) return;
      n.angekuendigt = true;
      await _sende({
        't': 'datei',
        'id': n.id,
        'name': n.dateiName,
        'mime': mime,
        'groesse': daten.length,
        'teile': teile,
        'sha': base64Encode(sha.bytes),
      });
      for (var i = 0; i < teile; i++) {
        if (_abgebrochen.contains(n.id)) return;
        final von = i * teilGroesse;
        final bis = min(von + teilGroesse, daten.length);
        await _sende({
          't': 'teil',
          'id': n.id,
          'i': i,
          'd': base64Encode(Uint8List.sublistView(daten, von, bis)),
        });
        n.uebertragen = bis;
        notifyListeners();
      }
      await _sende({'t': 'fertig', 'id': n.id});
    } catch (_) {
      n.fehler = 'Übertragung abgebrochen';
      notifyListeners();
    }
  }

  Future<void> abbrechen(RaumNachricht n) async {
    if (!n.vonMir || n.angekommen) return;
    _abgebrochen.add(n.id);
    n.fehler = 'Abgebrochen';
    notifyListeners();
    // Noch nicht angekündigt: Die Gegenseite weiß nichts davon.
    if (!n.angekuendigt) return;
    try {
      await _sende({'t': 'abbruch', 'id': n.id});
    } catch (_) {}
  }

  // ------------------------------------------------------------ Empfangen

  Future<void> _verarbeite(Map<String, dynamic> m) async {
    final id = m['id'];
    if (id is! String || id.isEmpty || id.length > 64) return;
    switch (m['t']) {
      case 'chat':
        final text = m['text'];
        if (text is! String || text.isEmpty || text.length > maxTextLaenge) {
          return;
        }
        if (_finde(id) != null) return; // doppelt
        _neu(
          RaumNachricht(
            id: id,
            vonMir: false,
            zeit: DateTime.now(),
            text: text,
          ),
        );
        _bestaetige(id);
      case 'ack':
        final n = _finde(id);
        if (n != null && n.vonMir) {
          n.angekommen = true;
          notifyListeners();
        }
      case 'datei':
        _dateiAnkuendigung(id, m);
      case 'teil':
        _teil(id, m);
      case 'fertig':
        await _fertig(id);
      case 'abbruch':
        final e = _eingaenge.remove(id);
        if (e != null) {
          e.wecker?.cancel();
          e.nachricht.fehler = 'Vom Absender abgebrochen';
          notifyListeners();
        }
    }
  }

  void _bestaetige(String id) {
    _sende({'t': 'ack', 'id': id}).catchError((Object _) {});
  }

  void _dateiAnkuendigung(String id, Map<String, dynamic> m) {
    final name = m['name'];
    final mime = m['mime'];
    final groesse = m['groesse'];
    final teile = m['teile'];
    final sha = m['sha'];
    if (name is! String ||
        mime is! String ||
        mime.length > 100 ||
        groesse is! int ||
        teile is! int ||
        sha is! String) {
      return;
    }
    if (groesse < 0 || groesse > maxDateiGroesse) return;
    if (teile != (groesse / teilGroesse).ceil()) return;
    if (_finde(id) != null) return;
    if (_eingaenge.length >= maxGleichzeitigEingehend) return;
    _speicherBegrenzen(zusaetzlich: groesse);
    if (_speicherBelegt + groesse > maxSpeicher) return;
    final n = RaumNachricht(
      id: id,
      vonMir: false,
      zeit: DateTime.now(),
      dateiName: sichererName(name),
      mime: mime,
      groesse: groesse,
    );
    final e = _Eingang(n, teile, sha);
    _eingaenge[id] = e;
    e.wecker = Timer(empfangsPause, () => _zeitUm(id));
    _neu(n);
  }

  void _teil(String id, Map<String, dynamic> m) {
    final e = _eingaenge[id];
    final i = m['i'];
    final d = m['d'];
    if (e == null || i is! int || d is! String) return;
    if (i != e.naechstes || i >= e.teile) {
      return _verwerfe(id, e, 'Teile in falscher Reihenfolge');
    }
    final Uint8List bytes;
    try {
      bytes = base64Decode(d);
    } catch (_) {
      return _verwerfe(id, e, 'Beschädigte Daten');
    }
    // Jeder Teil hat genau die erwartete Länge (der letzte den Rest) – so
    // lassen sich keine Millionen Mini-Teile einschleusen.
    final erwartet = i < e.teile - 1
        ? teilGroesse
        : e.nachricht.groesse - (e.teile - 1) * teilGroesse;
    if (bytes.length != erwartet) {
      return _verwerfe(id, e, 'Teil hat falsche Länge');
    }
    e.wecker?.cancel();
    e.wecker = Timer(empfangsPause, () => _zeitUm(id));
    e.puffer.add(bytes);
    e.naechstes++;
    e.nachricht.uebertragen = e.puffer.length;
    notifyListeners();
  }

  void _zeitUm(String id) {
    final e = _eingaenge[id];
    if (e != null) _verwerfe(id, e, 'Übertragung abgerissen');
  }

  Future<void> _fertig(String id) async {
    final e = _eingaenge.remove(id);
    if (e == null) return;
    e.wecker?.cancel();
    if (e.naechstes != e.teile || e.puffer.length != e.nachricht.groesse) {
      return _verwerfe(id, e, 'Datei unvollständig');
    }
    final daten = e.puffer.takeBytes();
    final sha = base64Encode((await Sha256().hash(daten)).bytes);
    if (sha != e.sha) {
      return _verwerfe(id, e, 'Prüfsumme falsch – Datei verworfen');
    }
    e.nachricht.daten = daten;
    e.nachricht.uebertragen = daten.length;
    notifyListeners();
    _bestaetige(id);
  }

  void _verwerfe(String id, _Eingang e, String grund) {
    _eingaenge.remove(id);
    e.wecker?.cancel();
    e.puffer.clear();
    e.nachricht.fehler = grund;
    notifyListeners();
  }

  @override
  void dispose() {
    _abo?.cancel();
    for (final e in _eingaenge.values) {
      e.wecker?.cancel();
    }
    _eingaenge.clear();
    super.dispose();
  }
}

class _Eingang {
  final RaumNachricht nachricht;
  final int teile;
  final String sha;
  final BytesBuilder puffer = BytesBuilder(copy: false);
  int naechstes = 0;
  Timer? wecker;
  _Eingang(this.nachricht, this.teile, this.sha);
}
