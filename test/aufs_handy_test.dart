import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/aufs_handy_screen.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'hilfe/l10n_app.dart';

void main() {
  test('Download-Adressen zeigen auf GitHub-Releases', () {
    expect(apkUrl, startsWith('https://github.com/'));
    expect(apkUrl, endsWith('/releases/latest/download/HoneyBadgerChess.apk'));
    expect(apkAltUrl, endsWith('HoneyBadgerChess-32bit.apk'));
  });

  testWidgets('Seite zeigt Android, iPhone und QR-Code', (t) async {
    await t.pumpWidget(hbcTestApp(home: AufsHandyScreen()));
    expect(find.text('Android-App herunterladen'), findsOneWidget);
    expect(find.text('iPhone & iPad'), findsOneWidget);
    await t.scrollUntilVisible(find.byType(QrImageView), 200);
    expect(find.byType(QrImageView), findsOneWidget);
  });
}
