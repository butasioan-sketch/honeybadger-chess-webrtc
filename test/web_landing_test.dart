import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/teilen.dart';

/// HB-07: Teilen + QR auf der Web-Startseite, ohne Fremd-Skripte.
///
/// Mit `QR_SCHREIBEN=1` schreibt dieser Test web/qr-app.svg neu
/// (tool/web_qr_erzeugen.sh). Ohne die Variable prueft er nur.
void main() {
  final html = File('web/index.html').readAsStringSync();
  final svgDatei = File('web/qr-app.svg');
  final erwartetesSvg = teilenQrSvg(teilenQrCode(webQrUrl));

  if (Platform.environment['QR_SCHREIBEN'] == '1') {
    svgDatei.writeAsStringSync(erwartetesSvg);
  }

  test('QR-Adresse ist die Vercel-Startseite', () {
    expect(webQrUrl, 'https://honey-badger-chess.vercel.app/');
  });

  test('web/qr-app.svg passt zum Code (lokal erzeugt)', () {
    expect(svgDatei.existsSync(), isTrue, reason: 'tool/web_qr_erzeugen.sh');
    expect(svgDatei.readAsStringSync(), erwartetesSvg);
  });

  test('SVG ist eigenstaendig: keine fremden Verweise', () {
    final svg = svgDatei.readAsStringSync();
    expect(svg, isNot(contains('href')));
    expect(svg, isNot(contains('<script')));
  });

  test('Startseite zeigt QR-Code, Adresse und Teilen-Links', () {
    expect(html, contains('src="qr-app.svg"'));
    expect(html, contains('>$webQrUrl<'));
    final links = teilenLinks(webQrUrl);
    expect(html, contains('href="${links.whatsapp}"'));
    expect(html, contains('href="${links.facebook}"'));
  });

  test('keine Fremd-Skripte: einzig flutter_bootstrap.js wird geladen', () {
    final quellen = RegExp(
      r'<script[^>]*\bsrc="([^"]*)"',
    ).allMatches(html).map((m) => m.group(1)).toList();
    expect(quellen, ['flutter_bootstrap.js']);
    expect(html, isNot(contains('<iframe')));
  });

  test('Startseite verschwindet erst beim ersten App-Bild', () {
    expect(html, contains('id="hbc-start"'));
    expect(html, contains("'flutter-first-frame'"));
  });
}
