import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:honey_badger_chess/main.dart';

void main() {
  testWidgets('App startet und zeigt das Hauptmenue', (tester) async {
    // Onboarding als bereits gesehen markieren, damit der Startup-Gate
    // direkt zum Hauptmenue durchreicht - das Onboarding selbst hat einen
    // eigenen Test (onboarding_screen_test.dart).
    SharedPreferences.setMockInitialValues({'onboarding_seen': true});

    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const HoneyBadgerChessApp());
    await tester.pump(); // async onboarding-Check im Startup-Gate durchlaufen

    expect(find.text('HONEY BADGER CHESS'), findsOneWidget);
    expect(find.text('Gegen den Dachs'), findsOneWidget);
    expect(find.text('Zu zweit'), findsOneWidget);
    expect(find.text('Geheimbotschaft'), findsOneWidget);
  });
}
