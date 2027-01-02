import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

// Der Browser nimmt Opus im WebM-Container auf.
const opusEndung = 'weba';
const opusMime = 'audio/webm';

/// Im Browser wird kein Pfad gebraucht; die Aufnahme bleibt im Speicher.
Future<String> aufnahmePfad(String endung) async => '';

/// Liest die Aufnahme aus der Blob-Adresse und gibt sie wieder frei.
Future<Uint8List> aufnahmeLesen(String pfad) async {
  try {
    final antwort = await web.window.fetch(pfad.toJS).toDart;
    final puffer = await antwort.arrayBuffer().toDart;
    return puffer.toDart.asUint8List();
  } finally {
    if (pfad.startsWith('blob:')) web.URL.revokeObjectURL(pfad);
  }
}
