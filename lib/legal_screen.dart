// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'l10n/l10n.dart';
import 'legal_markdown.dart';
import 'ui/hbc_theme.dart';

/// Rechtliches-Hub: Datenschutz, Impressum, Open-Source-Lizenzen.
///
/// Zeigt docs/legal/PRIVACY.de.md und docs/legal/IMPRESSUM.md genau so an,
/// wie sie im Repo liegen - nichts wird hier zusaetzlich erfunden.
/// test/legal_texts_test.dart prueft, dass kein Geruest-Platzhalter mehr
/// darin steht. Die Rechtstexte bleiben bewusst Deutsch (verbindliche
/// Fassung); in anderen App-Sprachen steht ein Hinweis darueber.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.legalTitle)),
      body: ListView(
        children: [
          _LegalTile(
            icon: Icons.privacy_tip_outlined,
            label: l.legalPrivacy,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => _LegalDocScreen(
                  title: l.legalPrivacy,
                  assetPath: 'docs/legal/PRIVACY.de.md',
                ),
              ),
            ),
          ),
          _LegalTile(
            icon: Icons.description_outlined,
            label: l.legalImprint,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => _LegalDocScreen(
                  title: l.legalImprint,
                  assetPath: 'docs/legal/IMPRESSUM.md',
                ),
              ),
            ),
          ),
          _LegalTile(
            icon: Icons.code,
            label: l.legalLicenses,
            onTap: () =>
                showLicensePage(context: context, applicationName: l.appTitle),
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
      trailing: Icon(Icons.chevron_right, color: HbcColors.inkMuted),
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
    // Rechtstexte gibt es nur auf Deutsch: in jeder anderen Sprache ein
    // Hinweis, dass die deutsche Fassung gilt.
    final deutsch = Localizations.localeOf(context).languageCode == 'de';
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
              children: [
                if (!deutsch)
                  _DeutschVerbindlich(context.l10n.legalGermanBinding),
                // Deutscher Text bleibt links-nach-rechts, auch in RTL-Sprachen.
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: legalWidgets(context, snapshot.data!),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Hinweiskasten über einem deutschen Rechtstext in einer anderen Sprache.
class _DeutschVerbindlich extends StatelessWidget {
  final String text;
  const _DeutschVerbindlich(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('legal-deutsch-verbindlich'),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: HbcColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: HbcColors.gold),
      ),
      child: Row(
        children: [
          Icon(Icons.translate, color: HbcColors.gold),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
