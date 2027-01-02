import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

// Der Browser nimmt Opus meist im WebM-Container auf; der tatsächliche Typ
// kommt beim Lesen aus dem Blob.
const opusEndung = 'weba';
const opusMime = 'audio/webm';

/// Im Browser wird kein Pfad gebraucht; die Aufnahme bleibt im Speicher.
Future<String> aufnahmePfad(String endung) async => '';

/// Liest die Aufnahme aus der Blob-Adresse, mit dem Typ des Blobs.
Future<(Uint8List, String?)> aufnahmeLesen(String pfad) async {
  final antwort = await web.window.fetch(pfad.toJS).toDart;
  final blob = await antwort.blob().toDart;
  final puffer = await blob.arrayBuffer().toDart;
  return (puffer.toDart.asUint8List(), blob.type);
}

/// Gibt die Blob-Adresse frei.
Future<void> aufraeumen(String pfad) async {
  if (pfad.startsWith('blob:')) web.URL.revokeObjectURL(pfad);
}
