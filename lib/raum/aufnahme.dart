import 'dart:async';
import 'dart:typed_data';

import 'package:record/record.dart';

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

/// Sprachaufnahme über das Mikrofon. Die Aufnahme bleibt im Speicher bzw.
/// in einer temporären Datei, die nach dem Lesen gelöscht wird, und geht
/// danach wie jede Datei verschlüsselt über den Raum.
class Sprachaufnahme {
  /// Obergrenze, damit eine vergessene Aufnahme nicht endlos wächst.
  static const maxDauer = Duration(minutes: 5);

  AudioRecorder? _r;
  DateTime? _start;
  String _endung = 'm4a';
  String _mime = 'audio/mp4';
  Timer? _grenze;

  bool get laeuft => _start != null;
  Duration get dauer =>
      _start == null ? Duration.zero : DateTime.now().difference(_start!);

  /// Startet die Aufnahme. Liefert false, wenn kein Mikrofon erlaubt oder
  /// vorhanden ist. [beiGrenze] wird nach [maxDauer] aufgerufen.
  Future<bool> starten({void Function()? beiGrenze}) async {
    if (laeuft) return true;
    final r = _r ??= AudioRecorder();
    try {
      if (!await r.hasPermission()) return false;
      // AAC (m4a) spielt überall ab; sonst Opus (Firefox: WebM-Container).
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
      final pfad = await plattform.aufnahmePfad(_endung);
      await r.start(
        RecordConfig(encoder: enc, bitRate: 64000, numChannels: 1),
        path: pfad,
      );
      _start = DateTime.now();
      _grenze = Timer(maxDauer, () => beiGrenze?.call());
      return true;
    } catch (_) {
      _start = null;
      return false;
    }
  }

  /// Beendet die Aufnahme und liefert sie (null bei Fehler oder < 0,5 s).
  Future<Sprachnachricht?> beenden() async {
    if (!laeuft) return null;
    final d = dauer;
    _aufraeumen();
    try {
      final pfad = await _r!.stop();
      if (pfad == null) return null;
      final bytes = await plattform.aufnahmeLesen(pfad);
      if (d < const Duration(milliseconds: 500) || bytes.isEmpty) return null;
      final t = DateTime.now();
      String z(int n) => n.toString().padLeft(2, '0');
      final name =
          'Sprachnachricht-${z(t.hour)}${z(t.minute)}${z(t.second)}.$_endung';
      return Sprachnachricht(bytes, name, _mime, d);
    } catch (_) {
      return null;
    }
  }

  /// Bricht ab, ohne etwas zu senden.
  Future<void> verwerfen() async {
    if (!laeuft) return;
    _aufraeumen();
    try {
      final pfad = await _r!.stop();
      if (pfad != null) await plattform.aufnahmeLesen(pfad);
    } catch (_) {}
  }

  void _aufraeumen() {
    _start = null;
    _grenze?.cancel();
    _grenze = null;
  }

  Future<void> dispose() async {
    await verwerfen();
    await _r?.dispose();
    _r = null;
  }
}
