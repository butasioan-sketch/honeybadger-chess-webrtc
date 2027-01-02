import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

Future<void> speichern(String name, String mime, Uint8List daten) async {
  // Immer als neutrale Datei: Der Browser stellt nichts dar und führt nichts
  // aus, egal welchen Typ die Gegenseite angegeben hat.
  final blob = web.Blob(
    [daten.toJS].toJS,
    web.BlobPropertyBag(type: 'application/octet-stream'),
  );
  final url = web.URL.createObjectURL(blob);
  final a = web.HTMLAnchorElement()
    ..href = url
    ..download = name
    ..style.display = 'none';
  web.document.body?.append(a);
  a.click();
  a.remove();
  // Kurz warten, damit der Browser den Download übernommen hat.
  await Future<void>.delayed(const Duration(seconds: 2));
  web.URL.revokeObjectURL(url);
}
