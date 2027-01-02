import 'dart:typed_data';

import 'speichern_io.dart'
    if (dart.library.js_interop) 'speichern_web.dart'
    as plattform;

/// Speichert/teilt eine empfangene Datei: im Browser als Download, auf dem
/// Handy über das System-Teilen-Menü (dort „In Dateien speichern“, Drive,
/// andere App …). Öffnet nie selbst etwas.
Future<void> dateiSpeichern(String name, String mime, Uint8List daten) =>
    plattform.speichern(name, mime, daten);
