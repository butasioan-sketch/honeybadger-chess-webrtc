// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'legal_markdown.dart';
import 'ui/hbc_theme.dart';

/// Rechtliches-Hub: Datenschutz, Impressum, Open-Source-Lizenzen.
///
/// Zeigt docs/legal/PRIVACY.de.md und docs/legal/IMPRESSUM.md genau so an,
/// wie sie im Repo liegen - nichts wird hier zusaetzlich erfunden.
/// test/legal_texts_test.dart prueft, dass kein Geruest-Platzhalter mehr
/// darin steht.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rechtliches')),
      body: ListView(
        children: [
          _LegalTile(
            icon: Icons.privacy_tip_outlined,
            label: 'Datenschutz',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const _LegalDocScreen(
                  title: 'Datenschutz',
                  assetPath: 'docs/legal/PRIVACY.de.md',
                ),
              ),
            ),
          ),
          _LegalTile(
            icon: Icons.description_outlined,
            label: 'Impressum',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const _LegalDocScreen(
                  title: 'Impressum',
                  assetPath: 'docs/legal/IMPRESSUM.md',
                ),
              ),
            ),
          ),
          _LegalTile(
            icon: Icons.code,
            label: 'Open-Source-Lizenzen',
            onTap: () => showLicensePage(
              context: context,
              applicationName: 'Honey Badger Chess',
            ),
          ),
        ],
      ),
    );
  }
}

class _LegalTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _LegalTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: HbcColors.gold),
      title: Text(label),
      trailing: const Icon(Icons.chevron_right, color: HbcColors.inkMuted),
      onTap: onTap,
    );
  }
}

/// Zeigt eine der Dateien aus docs/legal/ formatiert an (Ueberschriften,
/// Listen, fett) - mit eigenem kleinen Leser, ohne neue Abhaengigkeit.
class _LegalDocScreen extends StatelessWidget {
  final String title;
  final String assetPath;

  const _LegalDocScreen({required this.title, required this.assetPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: FutureBuilder<String>(
        future: DefaultAssetBundle.of(context).loadString(assetPath),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return SelectionArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: legalWidgets(context, snapshot.data!),
            ),
          );
        },
      ),
    );
  }
}
