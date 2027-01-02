import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

Future<void> speichern(String name, String mime, Uint8List daten) async {
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile.fromData(daten, name: name, mimeType: mime)],
      fileNameOverrides: [name],
    ),
  );
}
