// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/main.dart';
import 'package:honey_badger_chess/support_url.dart';
import 'package:honey_badger_chess/ui/hbc_theme.dart';

import 'hilfe/l10n_app.dart';

Future<void> _zeigeMenue(WidgetTester tester, String link) async {
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    hbcTestApp(
      theme: buildHbcTheme(),
      home: MainMenu(supportLink: link),
    ),
  );
}

void main() {
  group('istSupportUrlGesetzt', () {
    test('Platzhalter gilt als nicht gesetzt', () {
      expect(istSupportUrlGesetzt('https://ko-fi.com/DEIN-NAME-HIER'), isFalse);
      expect(istSupportUrlGesetzt(''), isFalse);
    });

    test('Release nutzt Jonnys PayPal.Me-Link', () {
      expect(supportUrl, 'https://paypal.me/ioanbutas');
      expect(istSupportUrlGesetzt(supportUrl), isTrue);
    });

    test('echte Adresse gilt als gesetzt', () {
      expect(istSupportUrlGesetzt('https://example.org/spende'), isTrue);
    });
  });

  testWidgets('mit Platzhalter ist kein Spenden-Eintrag sichtbar', (
    tester,
  ) async {
    await _zeigeMenue(tester, 'https://ko-fi.com/DEIN-NAME-HIER');
    expect(find.text('Unterstützen'), findsNothing);
    expect(find.text('Rechtliches'), findsOneWidget);
  });

  testWidgets('mit echter Adresse erscheint der Spenden-Eintrag', (
    tester,
  ) async {
    await _zeigeMenue(tester, 'https://example.org/spende');
    expect(find.text('Unterstützen'), findsOneWidget);
  });

  testWidgets('Standard-Menue richtet sich nach support_url.dart', (
    tester,
  ) async {
    await _zeigeMenue(tester, supportUrl);
    expect(
      find.text('Unterstützen'),
      istSupportUrlGesetzt(supportUrl) ? findsOneWidget : findsNothing,
    );
  });
}
