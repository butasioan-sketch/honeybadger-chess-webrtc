// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:honey_badger_chess/main.dart';
import 'package:honey_badger_chess/teilen.dart';
import 'package:honey_badger_chess/teilen_sheet.dart';
import 'package:honey_badger_chess/ui/hbc_theme.dart';

import 'hilfe/l10n_app.dart';

/// Hell/Dunkel-Matrix eines QR-Codes, zum Vergleich zweier Codes.
List<List<bool>> _matrix(QrCode qr) {
  final img = QrImage(qr);
  return [
    for (var r = 0; r < img.moduleCount; r++)
      [for (var c = 0; c < img.moduleCount; c++) img.isDark(r, c)],
  ];
}

void main() {
  group('teilenLinks', () {
    test('App-Adresse ist genau die Vercel-Adresse', () {
      expect(appUrl, 'https://honey-badger-chess.vercel.app');
    });

    test('WhatsApp: wa.me mit kodiertem Text + Adresse', () {
      final links = teilenLinks(appUrl, text: 'Spiel mit: Ä & ö?');
      expect(
        links.whatsapp.toString(),
        'https://wa.me/?text=Spiel%20mit%3A%20%C3%84%20%26%20%C3%B6%3F%20'
        'https%3A%2F%2Fhoney-badger-chess.vercel.app',
      );
      expect(links.whatsapp.host, 'wa.me');
      expect(
        links.whatsapp.queryParameters['text'],
        'Spiel mit: Ä & ö? https://honey-badger-chess.vercel.app',
      );
    });

    test('Facebook: sharer.php mit kodierter Adresse', () {
      final links = teilenLinks(appUrl);
      expect(
        links.facebook.toString(),
        'https://www.facebook.com/sharer/sharer.php?u='
        'https%3A%2F%2Fhoney-badger-chess.vercel.app',
      );
      expect(links.facebook.queryParameters['u'], appUrl);
    });

    test('Standardtext enthält Adresse am Ende, ohne Text nur Adresse', () {
      final standard = teilenLinks(appUrl).whatsapp.queryParameters['text']!;
      expect(standard, startsWith('Honey Badger Chess'));
      expect(standard, endsWith(' $appUrl'));
      expect(teilenText(appUrl, text: ''), appUrl);
    });
  });

  group('teilenQrCode', () {
    test('kodiert genau die App-Adresse (Byte für Byte gleiche Matrix)', () {
      final ist = _matrix(teilenQrCode(appUrl));
      final soll = _matrix(
        QrCode.fromData(data: appUrl, errorCorrectLevel: QrErrorCorrectLevel.M),
      );
      expect(ist, soll);
      // Gegenprobe: schon ein Schrägstrich mehr ergibt einen anderen Code.
      expect(ist, isNot(_matrix(teilenQrCode('$appUrl/'))));
    });
  });

  group('TeilenSheet', () {
    late List<Uri> geoeffnet;
    late List<String> geteilt;
    late List<String> zwischenablage;

    Future<void> zeige(WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            zwischenablage.add((call.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );

      await tester.pumpWidget(
        hbcTestApp(
          theme: buildHbcTheme(),
          home: Scaffold(
            body: TeilenSheet(
              oeffneUrl: (uri) async {
                geoeffnet.add(uri);
                return true;
              },
              systemTeilen: (text) async => geteilt.add(text),
            ),
          ),
        ),
      );
    }

    setUp(() {
      geoeffnet = [];
      geteilt = [];
      zwischenablage = [];
    });

    testWidgets('zeigt 4 Knöpfe + QR, sendet vor dem Tippen nichts', (
      tester,
    ) async {
      await zeige(tester);

      expect(find.byKey(const Key('teilen-whatsapp')), findsOneWidget);
      expect(find.byKey(const Key('teilen-facebook')), findsOneWidget);
      expect(find.byKey(const Key('teilen-system')), findsOneWidget);
      expect(find.byKey(const Key('teilen-kopieren')), findsOneWidget);
      expect(find.textContaining('Instagram, TikTok'), findsOneWidget);

      final qr = tester.widget<HbcQrCode>(find.byType(HbcQrCode));
      expect(qr.daten, appUrl);
      expect(find.byType(QrImageView), findsOneWidget);
      expect(find.bySemanticsLabel('QR-Code: $appUrl'), findsOneWidget);

      expect(geoeffnet, isEmpty);
      expect(geteilt, isEmpty);
      expect(zwischenablage, isEmpty);
    });

    testWidgets('WhatsApp/Facebook öffnen genau die gebauten Links', (
      tester,
    ) async {
      await zeige(tester);
      final links = teilenLinks(appUrl);

      await tester.tap(find.byKey(const Key('teilen-whatsapp')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('teilen-facebook')));
      await tester.pump();

      expect(geoeffnet, [links.whatsapp, links.facebook]);
      expect(geteilt, isEmpty);
    });

    testWidgets('System-Teilen bekommt Text mit Adresse', (tester) async {
      await zeige(tester);
      await tester.tap(find.byKey(const Key('teilen-system')));
      await tester.pump();
      expect(geteilt, [teilenText(appUrl)]);
      expect(geoeffnet, isEmpty);
    });

    testWidgets('Link kopieren legt genau die Adresse ab', (tester) async {
      await zeige(tester);
      await tester.tap(find.byKey(const Key('teilen-kopieren')));
      await tester.pump();
      expect(zwischenablage, [appUrl]);
      expect(find.text('Link kopiert'), findsOneWidget);
    });

    testWidgets('Fehlschlag beim Öffnen zeigt Hinweis statt Absturz', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(400, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        hbcTestApp(
          home: Scaffold(
            body: TeilenSheet(
              oeffneUrl: (_) async => false,
              systemTeilen: (_) async => throw Exception('nicht verfügbar'),
            ),
          ),
        ),
      );
      await tester.tap(find.byKey(const Key('teilen-whatsapp')));
      await tester.pump();
      expect(
        find.textContaining('Konnte nicht geöffnet werden'),
        findsOneWidget,
      );
    });
  });

  testWidgets('Hauptmenü hat "Teilen" und öffnet das Teilen-Blatt', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'onboarding_seen': true});
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const HoneyBadgerChessApp());
    await tester.pump();

    await tester.ensureVisible(find.text('Teilen'));
    await tester.tap(find.text('Teilen'));
    await tester.pumpAndSettle();
    expect(find.text('Honey Badger Chess teilen'), findsOneWidget);
    expect(find.byType(HbcQrCode), findsOneWidget);
  });
}
