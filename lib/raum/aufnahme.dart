import 'dart:async';
import 'dart:typed_data';

import 'package:record/record.dart';

import '../l10n/l10n.dart';

import 'aufnahme_io.dart'
    if (dart.library.js_interop) 'aufnahme_web.dart'
    as plattform;

/// Eine fertige Sprachaufnahme: Bytes, Dateiname, Typ, Länge.
class Sprachnachricht {
  final Uint8List daten;
  final String name;
  final String mime;
  final Duration dauer;
  const Sprachnachricht(this.daten, this.name, this.mime, this.dauer);
}

enum _Zustand { aus, startet, laeuft, stoppt }

/// Sprachaufnahme über das Mikrofon. Die Aufnahme liegt im Speicher (Web)
/// bzw. in einer temporären Datei (Handy), die beim Beenden oder Verwerfen
/// gelöscht wird, und geht danach wie jede Datei verschlüsselt über den Raum.
///
/// Zustände aus → startet → laeuft → stoppt → aus, synchron gesperrt: ein
/// Doppeltipp startet keine zweite Aufnahme, ein Doppeltipp auf Senden
/// stoppt nicht zweimal.
class Sprachaufnahme {
  /// Obergrenze, damit eine vergessene Aufnahme nicht endlos wächst.
  static const maxDauer = Duration(minutes: 5);

  AudioRecorder? _r;
  _Zustand _zustand = _Zustand.aus;
  DateTime? _start;
  String _endung = 'm4a';
  String _mime = 'audio/mp4';
  String? _pfad;
  Timer? _grenze;
  bool _verwerfenNachStart = false;

  /// Läuft oder startet gerade (Mikrofon ist oder wird gleich an).
  bool get aktiv => _zustand == _Zustand.startet || _zustand == _Zustand.laeuft;
  bool get laeuft => _zustand == _Zustand.laeuft;
  Duration get dauer =>
      _start == null ? Duration.zero : DateTime.now().difference(_start!);

  /// Startet die Aufnahme. Liefert false, wenn kein Mikrofon erlaubt oder
  /// vorhanden ist oder schon eine Aufnahme läuft. [beiGrenze] wird nach
  /// [maxDauer] aufgerufen.
  Future<bool> starten({void Function()? beiGrenze}) async {
    if (_zustand != _Zustand.aus) return false;
    _zustand = _Zustand.startet;
    _verwerfenNachStart = false;
    final r = _r ??= AudioRecorder();
    try {
      if (!await r.hasPermission()) {
        _zustand = _Zustand.aus;
        return false;
      }
      // AAC (m4a) spielt überall ab; sonst Opus, sonst WAV.
      AudioEncoder enc;
      if (await r.isEncoderSupported(AudioEncoder.aacLc)) {
        enc = AudioEncoder.aacLc;
        _endung = 'm4a';
        _mime = 'audio/mp4';
      } else if (await r.isEncoderSupported(AudioEncoder.opus)) {
        enc = AudioEncoder.opus;
        _endung = plattform.opusEndung;
        _mime = plattform.opusMime;
      } else {
        enc = AudioEncoder.wav;
        _endung = 'wav';
        _mime = 'audio/wav';
      }
      _pfad = await plattform.aufnahmePfad(_endung);
      await r.start(
        RecordConfig(encoder: enc, bitRate: 64000, numChannels: 1),
        path: _pfad!,
      );
      _start = DateTime.now();
      _zustand = _Zustand.laeuft;
      _grenze = Timer(maxDauer, () => beiGrenze?.call());
      // Während des Starts verworfen (Seite zu, Verbindung weg)?
      if (_verwerfenNachStart) {
        await verwerfen();
        return false;
      }
      return true;
    } catch (_) {
      await _freigeben(null);
      return false;
    }
  }

  /// Beendet die Aufnahme und liefert sie (null bei Fehler oder < 0,5 s).
  Future<Sprachnachricht?> beenden() async {
    if (_zustand != _Zustand.laeuft) return null;
    _zustand = _Zustand.stoppt;
    final d = dauer;
    _grenze?.cancel();
    String? ergebnis;
    try {
      ergebnis = await _r!.stop();
      if (ergebnis == null) return null;
      final (bytes, blobTyp) = await plattform.aufnahmeLesen(ergebnis);
      if (d < const Duration(milliseconds: 500) || bytes.isEmpty) return null;
      final t = DateTime.now();
      String z(int n) => n.toString().padLeft(2, '0');
      // Tatsächlichen Typ des Browsers übernehmen, wenn er einen meldet.
      final mime = _mimeAus(blobTyp) ?? _mime;
      final name =
          '${tr.voiceFileName('${z(t.hour)}${z(t.minute)}${z(t.second)}')}'
          '.${_endungFuer(mime)}';
      return Sprachnachricht(bytes, name, mime, d);
    } catch (_) {
      return null;
    } finally {
      await _freigeben(ergebnis);
    }
  }

  /// Bricht ab, ohne etwas zu senden. Auch während des Starts möglich.
  Future<void> verwerfen() async {
    if (_zustand == _Zustand.startet) {
      _verwerfenNachStart = true;
      return;
    }
    if (_zustand != _Zustand.laeuft) return;
    _zustand = _Zustand.stoppt;
    _grenze?.cancel();
    String? ergebnis;
    try {
      ergebnis = await _r!.stop();
    } catch (_) {
    } finally {
      await _freigeben(ergebnis);
    }
  }

  /// Räumt immer vollständig auf: Mikrofon aus (Recorder verwerfen, falls
  /// stop() fehlschlug), Zwischendatei/Blob weg, Zustand aus.
  Future<void> _freigeben(String? ergebnis) async {
    _grenze?.cancel();
    _grenze = null;
    _start = null;
    final r = _r;
    try {
      if (r != null && await r.isRecording()) {
        _r = null;
        await r.dispose();
      }
    } catch (_) {
      _r = null;
    }
    for (final p in {ergebnis, _pfad}) {
      if (p != null && p.isNotEmpty) await plattform.aufraeumen(p);
    }
    _pfad = null;
    _zustand = _Zustand.aus;
  }

  static String? _mimeAus(String? blobTyp) {
    if (blobTyp == null || blobTyp.isEmpty) return null;
    final basis = blobTyp.split(';').first.trim().toLowerCase();
    return basis.startsWith('audio/') ? basis : null;
  }

  static String _endungFuer(String mime) => switch (mime) {
    'audio/mp4' || 'audio/x-m4a' => 'm4a',
    'audio/aac' => 'aac',
    'audio/webm' => 'weba',
    'audio/ogg' => 'ogg',
    'audio/opus' => 'opus',
    'audio/wav' || 'audio/x-wav' => 'wav',
    _ => 'm4a',
  };

  Future<void> dispose() async {
    await verwerfen();
    _verwerfenNachStart = true;
    final r = _r;
    _r = null;
    try {
      await r?.dispose();
    } catch (_) {}
  }
}
