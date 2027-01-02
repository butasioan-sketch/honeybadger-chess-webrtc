// Flutter 3.50 markiert flutter/material als veraltet (siehe teilen_sheet.dart).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'l10n/l10n.dart';
import 'teilen.dart';
import 'ui/hbc_theme.dart';

/// Öffentliches GitHub-Repo (Quelltext offen, Releases mit Prüfsummen).
const String repoUrl =
    'https://github.com/butasioan-sketch/honeybadger-chess-webrtc';

/// Immer die neueste Android-App (64 Bit – fast alle Handys seit 2017).
const String apkUrl = '$repoUrl/releases/latest/download/HoneyBadgerChess.apk';

/// Für ältere 32-Bit-Handys.
const String apkAltUrl =
    '$repoUrl/releases/latest/download/HoneyBadgerChess-32bit.apk';

/// Seite mit allen Versionen und SHA-256-Prüfsummen.
const String releasesUrl = '$repoUrl/releases/latest';

/// „Aufs Handy holen“: Android-App laden, Web-App auf den Startbildschirm,
/// oder QR-Code vom Laptop aus scannen.
class AufsHandyScreen extends StatelessWidget {
  const AufsHandyScreen({super.key});

  Future<void> _oeffne(String url) =>
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.getOnPhoneTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          const _Titel(Icons.android, 'Android'),
          FilledButton.icon(
            onPressed: () => _oeffne(apkUrl),
            icon: const Icon(Icons.download),
            label: Text(l.androidDownload),
          ),
          const SizedBox(height: 8),
          Text(
            l.androidInstallHelp,
            style: TextStyle(color: HbcColors.inkMuted),
          ),
          TextButton(
            onPressed: () => _oeffne(apkAltUrl),
            child: Text(l.androidOld32bit),
          ),
          TextButton(
            onPressed: () => _oeffne(releasesUrl),
            child: Text(l.allVersionsChecksums),
          ),
          const SizedBox(height: 20),
          _Titel(Icons.phone_iphone, l.iosHeading),
          Text(l.iosInstallHelp, style: TextStyle(color: HbcColors.inkMuted)),
          const SizedBox(height: 20),
          _Titel(Icons.install_mobile, l.noDownloadHeading),
          Text(l.noDownloadHelp, style: TextStyle(color: HbcColors.inkMuted)),
          const SizedBox(height: 24),
          _Titel(Icons.qr_code_2, l.laptopToPhoneHeading),
          Text(l.scanWithCamera, style: TextStyle(color: HbcColors.inkMuted)),
          const SizedBox(height: 12),
          Center(
            child: Semantics(
              label: l.qrToAppAddress(appUrl),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: QrImageView(
                  data: appUrl,
                  size: 200,
                  errorCorrectionLevel: qrFehlerkorrektur,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: SelectableText(
              appUrl,
              style: TextStyle(color: HbcColors.gold),
            ),
          ),
        ],
      ),
    );
  }
}

class _Titel extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Titel(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: HbcColors.gold),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
