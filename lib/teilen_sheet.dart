// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'teilen.dart';
import 'ui/hbc_theme.dart';

/// Oeffnet eine Adresse ausserhalb der App (WhatsApp, Facebook).
typedef UrlOeffner = Future<bool> Function(Uri uri);

/// Oeffnet das Teilen-Menue des Systems mit Text + Adresse.
typedef SystemTeilen = Future<void> Function(String text);

Future<bool> _standardUrlOeffner(Uri uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

Future<void> _standardSystemTeilen(String text) async {
  await SharePlus.instance.share(
    ShareParams(text: text, subject: 'Honey Badger Chess'),
  );
}

/// Zeigt das Teilen-Blatt von unten.
Future<void> showTeilenSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: HbcColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => const TeilenSheet(),
  );
}

/// "Teilen & App holen": WhatsApp, Facebook, System-Teilen (Instagram,
/// TikTok, Telegram ... nur dort), Link kopieren, lokal erzeugter QR-Code.
///
/// Keine Tracker, keine fremden Dienste: WhatsApp/Facebook bekommen erst
/// etwas, wenn der Mensch dort tippt. Die Oeffner sind austauschbar, damit
/// Tests pruefen koennen, dass vor dem Tippen nichts passiert.
class TeilenSheet extends StatelessWidget {
  final String url;
  final UrlOeffner oeffneUrl;
  final SystemTeilen systemTeilen;

  const TeilenSheet({
    super.key,
    this.url = appUrl,
    this.oeffneUrl = _standardUrlOeffner,
    this.systemTeilen = _standardSystemTeilen,
  });

  void _meldung(BuildContext context, String text) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _oeffnen(BuildContext context, Uri uri) async {
    var ok = false;
    try {
      ok = await oeffneUrl(uri);
    } catch (_) {
      ok = false;
    }
    if (!ok && context.mounted) {
      _meldung(context, 'Konnte nicht geöffnet werden - Link kopieren geht.');
    }
  }

  Future<void> _system(BuildContext context) async {
    try {
      await systemTeilen(teilenText(url));
    } catch (_) {
      if (context.mounted) {
        _meldung(context, 'Teilen-Menü nicht verfügbar - Link kopieren geht.');
      }
    }
  }

  Future<void> _kopieren(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) _meldung(context, 'Link kopiert');
  }

  @override
  Widget build(BuildContext context) {
    final links = teilenLinks(url);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Honey Badger Chess teilen',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Schick die App an Freunde - oder lass sie den QR-Code '
              'scannen. Erst wenn du tippst, öffnet sich die gewählte App.',
              style: TextStyle(color: HbcColors.inkMuted),
            ),
            const SizedBox(height: 16),
            _TeilenKnopf(
              key: const Key('teilen-whatsapp'),
              icon: Icons.chat_outlined,
              label: 'WhatsApp',
              onPressed: () => _oeffnen(context, links.whatsapp),
            ),
            const SizedBox(height: 8),
            _TeilenKnopf(
              key: const Key('teilen-facebook'),
              icon: Icons.thumb_up_outlined,
              label: 'Facebook',
              onPressed: () => _oeffnen(context, links.facebook),
            ),
            const SizedBox(height: 8),
            _TeilenKnopf(
              key: const Key('teilen-system'),
              icon: Icons.ios_share,
              label: 'Weitere Apps (Teilen-Menü)',
              onPressed: () => _system(context),
            ),
            const SizedBox(height: 4),
            const Text(
              'Instagram, TikTok und Telegram haben keinen eigenen '
              'Teilen-Link. Sie erscheinen nur im Teilen-Menü, wenn sie '
              'auf dem Gerät installiert sind.',
              style: TextStyle(fontSize: 12, color: HbcColors.inkMuted),
            ),
            const SizedBox(height: 8),
            _TeilenKnopf(
              key: const Key('teilen-kopieren'),
              icon: Icons.copy,
              label: 'Link kopieren',
              onPressed: () => _kopieren(context),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: HbcColors.obsidian,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: HbcColors.hairline),
              ),
              child: SelectableText(url, style: hbcMono),
            ),
            const SizedBox(height: 20),
            Center(child: HbcQrCode(daten: url)),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Mit der Handy-Kamera scannen, um die App zu öffnen.\n'
                'Der QR-Code entsteht auf deinem Gerät.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: HbcColors.inkMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TeilenKnopf extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _TeilenKnopf({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18, color: HbcColors.gold),
        label: Text(label),
      ),
    );
  }
}

/// QR-Code mit [daten], lokal erzeugt. Schwarz auf Weiss mit Ruhezone,
/// damit jede Kamera-App ihn sicher liest (Gold auf Obsidian waere zu
/// kontrastarm fuer manche Scanner).
class HbcQrCode extends StatelessWidget {
  final String daten;
  final double groesse;

  const HbcQrCode({super.key, required this.daten, this.groesse = 200});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'QR-Code: $daten',
      image: true,
      child: ExcludeSemantics(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: QrImageView.withQr(
            qr: teilenQrCode(daten),
            size: groesse,
            backgroundColor: Colors.white,
            padding: const EdgeInsets.all(12),
          ),
        ),
      ),
    );
  }
}
