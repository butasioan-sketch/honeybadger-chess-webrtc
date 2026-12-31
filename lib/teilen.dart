/// Teilen & QR-Code: reine Funktionen ohne Plattform-Zugriff, getestet in
/// test/teilen_test.dart. Vorbild: SozialKompass `lib/teilen.mjs`.
///
/// Grundsatz: Nichts geht an Dritte, bevor der Mensch tippt. Diese Datei
/// baut nur Adressen und den QR-Code - sie oeffnet nichts und sendet
/// nichts. Der QR-Code entsteht lokal (Paket `qr_flutter`/`qr`, BSD-3), nie ueber einen
/// fremden QR-Dienst.
library;

import 'package:qr_flutter/qr_flutter.dart'
    show QrCode, QrErrorCorrectLevel, QrImage;

/// Oeffentliche Adresse der Web-App/PWA.
const String appUrl = 'https://honey-badger-chess.vercel.app';

/// Text, der beim Teilen vor die Adresse gestellt wird.
const String teilenNachricht =
    'Honey Badger Chess - Schach gegen den Computer, zu zweit am Gerät '
    'oder online direkt von Gerät zu Gerät, ohne Konto:';

/// Fehlerkorrektur fuer den QR-Code: M (~15 %) wie beim SozialKompass -
/// robust genug fuer Bildschirm-Fotos, trotzdem kleine Matrix.
const int qrFehlerkorrektur = QrErrorCorrectLevel.M;

/// Web-Teilen-Adressen. Instagram und TikTok haben keine solche Adresse -
/// dort geht es nur ueber das System-Teilen-Menue oder "Link kopieren".
class TeilenLinks {
  final Uri whatsapp;
  final Uri facebook;

  const TeilenLinks({required this.whatsapp, required this.facebook});
}

/// Nachricht aus Text + Adresse (ohne Text nur die Adresse).
String teilenText(String url, {String text = teilenNachricht}) =>
    text.isEmpty ? url : '$text $url';

/// Baut die Teilen-Links. Kodierung wie `encodeURIComponent` in JS.
TeilenLinks teilenLinks(String url, {String text = teilenNachricht}) {
  final nachricht = teilenText(url, text: text);
  return TeilenLinks(
    whatsapp: Uri.parse(
      'https://wa.me/?text=${Uri.encodeComponent(nachricht)}',
    ),
    facebook: Uri.parse(
      'https://www.facebook.com/sharer/sharer.php?u=${Uri.encodeComponent(url)}',
    ),
  );
}

/// QR-Code fuer [url], lokal berechnet.
QrCode teilenQrCode(String url) =>
    QrCode.fromData(data: url, errorCorrectLevel: qrFehlerkorrektur);

/// Adresse, die der QR-Code auf der Web-Startseite (web/index.html) zeigt.
const String webQrUrl = '$appUrl/';

/// QR-Code als eigenstaendiges SVG (schwarz auf weiss, [rand] Module
/// Ruhezone). Fuer web/qr-app.svg - erzeugt lokal, kein fremder QR-Dienst.
/// Neu schreiben: `tool/web_qr_erzeugen.sh`.
String teilenQrSvg(QrCode qr, {int rand = 4}) {
  final img = QrImage(qr);
  final n = img.moduleCount;
  final groesse = n + 2 * rand;
  final pfad = StringBuffer();
  for (var r = 0; r < n; r++) {
    for (var c = 0; c < n; c++) {
      if (img.isDark(r, c)) pfad.write('M${c + rand} ${r + rand}h1v1h-1z');
    }
  }
  return '<svg xmlns="http://www.w3.org/2000/svg" '
      'viewBox="0 0 $groesse $groesse" shape-rendering="crispEdges" '
      'role="img" aria-label="QR-Code: $webQrUrl">'
      '<rect width="$groesse" height="$groesse" fill="#fff"/>'
      '<path fill="#000" d="$pfad"/>'
      '</svg>\n';
}
