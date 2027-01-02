import 'dart:io';
import 'dart:typed_data';

const opusEndung = 'ogg';
const opusMime = 'audio/ogg';

Future<String> aufnahmePfad(String endung) async {
  final d = await Directory.systemTemp.createTemp('hbc_sprache');
  return '${d.path}/aufnahme.$endung';
}

/// Liest die Aufnahme und löscht die temporäre Datei sofort.
Future<Uint8List> aufnahmeLesen(String pfad) async {
  final f = File(pfad);
  try {
    return await f.readAsBytes();
  } finally {
    try {
      await f.parent.delete(recursive: true);
    } catch (_) {}
  }
}
