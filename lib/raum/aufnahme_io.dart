import 'dart:io';
import 'dart:typed_data';

const opusEndung = 'ogg';
const opusMime = 'audio/ogg';

Future<String> aufnahmePfad(String endung) async {
  final d = await Directory.systemTemp.createTemp('hbc_sprache');
  return '${d.path}/aufnahme.$endung';
}

/// Liest die Aufnahme (Bytes, kein Blob-Typ auf dem Handy).
Future<(Uint8List, String?)> aufnahmeLesen(String pfad) async =>
    (await File(pfad).readAsBytes(), null);

/// Löscht die Zwischendatei samt ihrem temporären Ordner.
Future<void> aufraeumen(String pfad) async {
  try {
    final ordner = File(pfad).parent;
    if (ordner.path.contains('hbc_sprache')) {
      await ordner.delete(recursive: true);
    } else {
      await File(pfad).delete();
    }
  } catch (_) {}
}
