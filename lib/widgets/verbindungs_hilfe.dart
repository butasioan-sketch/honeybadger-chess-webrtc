// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../ui/hbc_theme.dart';

/// Kurz-Hilfe zum Code-Austausch: vier Schritte und ein ehrlicher Hinweis
/// zum Google-STUN-Dienst (sieht IP-Adressen; manche Netze verbinden nicht).
Future<void> zeigeVerbindungsHilfe(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final l = ctx.l10n;
      return AlertDialog(
        title: Text(l.connHelpTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final schritt in [
                l.connHelpStep1,
                l.connHelpStep2,
                l.connHelpStep3,
                l.connHelpStep4,
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(schritt),
                ),
              const SizedBox(height: 4),
              Text(
                l.connHelpNetwork,
                style: TextStyle(fontSize: 13, color: HbcColors.inkMuted),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l.close),
          ),
        ],
      );
    },
  );
}
