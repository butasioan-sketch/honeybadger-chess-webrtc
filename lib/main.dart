// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'
    show LicenseEntry, LicenseEntryWithLineBreaks, LicenseRegistry;
import 'package:flutter/services.dart';
import 'game_screen.dart';
import 'hbc_feedback.dart';
import 'connection_screen.dart';
import 'cipher_screen.dart';
import 'legal_screen.dart';
import 'onboarding_prefs.dart';
import 'onboarding_screen.dart';
import 'support_url.dart';
import 'teilen_sheet.dart';
import 'ui/hbc_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(_schriftLizenzen);
  // Vor dem ersten Bild laden, damit der Schalter gleich richtig steht.
  await HbcFeedback.ladeEinstellung();
  runApp(const HoneyBadgerChessApp());
}

/// Lizenz der mitgelieferten Figuren-Schrift (Noto Sans Symbols 2, OFL) fuer
/// "Rechtliches > Open-Source-Lizenzen".
Stream<LicenseEntry> _schriftLizenzen() async* {
  final text = await rootBundle.loadString('assets/fonts/OFL.txt');
  yield LicenseEntryWithLineBreaks(const ['Noto Sans Symbols 2'], text);
}

class HoneyBadgerChessApp extends StatelessWidget {
  const HoneyBadgerChessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Honey Badger Chess',
      debugShowCheckedModeBanner: false,
      theme: buildHbcTheme(),
      home: const _StartupGate(),
    );
  }
}

/// Entscheidet beim Start, ob das Onboarding (nur beim allerersten Start)
/// oder direkt das Hauptmenue gezeigt wird - kurzer leerer Frame statt
/// Spinner, da shared_preferences praktisch sofort antwortet.
class _StartupGate extends StatefulWidget {
  const _StartupGate();

  @override
  State<_StartupGate> createState() => _StartupGateState();
}

class _StartupGateState extends State<_StartupGate> {
  bool? _seen;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final seen = await hasSeenOnboarding();
    if (!mounted) return;
    setState(() => _seen = seen);
  }

  void _onOnboardingDone() {
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const MainMenu()));
  }

  @override
  Widget build(BuildContext context) {
    if (_seen == null) {
      return const Scaffold(backgroundColor: HbcColors.obsidian);
    }
    return _seen!
        ? const MainMenu()
        : OnboardingScreen(onDone: _onOnboardingDone);
  }
}

class MainMenu extends StatelessWidget {
  /// Adresse fuer "Unterstuetzen". Standard ist die Konstante aus
  /// support_url.dart; Tests koennen eine andere einsetzen.
  final String supportLink;

  const MainMenu({super.key, this.supportLink = supportUrl});

  void _openGame(BuildContext context, bool vsComputer) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => GameScreen(vsComputer: vsComputer)),
    );
  }

  void _openConnection(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ConnectionScreen()));
  }

  void _openCipher(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const CipherScreen()));
  }

  void _showSupportSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: HbcColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Honey Badger Chess unterstützen',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Die App ist kostenlos und ohne Werbung. Online-Partien '
              'laufen direkt zwischen den Geräten. Wer trotzdem etwas '
              'dalassen will, kann über PayPal freiwillig spenden:',
              style: TextStyle(color: HbcColors.inkMuted),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: HbcColors.obsidian,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: HbcColors.hairline),
              ),
              child: SelectableText(supportLink, style: hbcMono),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(ctx);
                var ok = true;
                try {
                  await Clipboard.setData(ClipboardData(text: supportLink));
                } catch (_) {
                  ok = false;
                }
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      ok
                          ? 'Link kopiert'
                          : 'Kopieren nicht möglich – bitte Link markieren',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.copy, size: 18),
              label: const Text('Link kopieren'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.flag, size: 72, color: HbcColors.gold),
              const SizedBox(height: 20),
              const Text(
                'Honey Badger Chess',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Schach - schnell & gnadenlos',
                style: TextStyle(fontSize: 14, color: HbcColors.inkMuted),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 300,
                child: Column(
                  children: [
                    _MenuRow(
                      label: 'Gegen Computer spielen',
                      onTap: () => _openGame(context, true),
                    ),
                    const SizedBox(height: 10),
                    _MenuRow(
                      label: 'Gegen Freund spielen',
                      onTap: () => _openGame(context, false),
                    ),
                    const SizedBox(height: 10),
                    _MenuRow(
                      label: 'Online verbinden',
                      onTap: () => _openConnection(context),
                    ),
                    const SizedBox(height: 10),
                    _MenuRow(
                      label: 'Visueller Cipher',
                      onTap: () => _openCipher(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 4,
                children: [
                  TextButton.icon(
                    onPressed: () => showTeilenSheet(context),
                    icon: const Icon(Icons.share_outlined, size: 16),
                    label: const Text('Teilen'),
                    style: TextButton.styleFrom(
                      foregroundColor: HbcColors.gold,
                    ),
                  ),
                  // Ausgeblendet, solange support_url.dart den Platzhalter
                  // enthaelt - kein Fantasie-Link im Build (HB-15).
                  if (istSupportUrlGesetzt(supportLink))
                    TextButton.icon(
                      onPressed: () => _showSupportSheet(context),
                      icon: const Icon(Icons.favorite_border, size: 16),
                      label: const Text('Unterstützen'),
                      style: TextButton.styleFrom(
                        foregroundColor: HbcColors.gold,
                      ),
                    ),
                  const KlangSchalter(),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const LegalScreen()),
                    ),
                    icon: const Icon(Icons.gavel_outlined, size: 16),
                    label: const Text('Rechtliches'),
                    style: TextButton.styleFrom(
                      foregroundColor: HbcColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Eine "Terminal-Zeile" im Hauptmenue statt eines eigenfarbigen
/// Material-Buttons pro Modus - eine einzige Optik fuer alle vier
/// Eintraege, Gold als einzige Akzentfarbe statt gruen/blau/orange/lila.
class _MenuRow extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _MenuRow({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HbcColors.surface,
      borderRadius: BorderRadius.circular(4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: HbcColors.hairline),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: [
              const Text(
                '>',
                style: TextStyle(
                  fontFamily: 'monospace',
                  color: HbcColors.gold,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(label, style: const TextStyle(fontSize: 16)),
              ),
              const Icon(
                Icons.chevron_right,
                color: HbcColors.inkMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Menü-Knopf „Klang an/aus“ (gespeichert, Haptik bleibt).
class KlangSchalter extends StatefulWidget {
  const KlangSchalter({super.key});

  @override
  State<KlangSchalter> createState() => _KlangSchalterState();
}

class _KlangSchalterState extends State<KlangSchalter> {
  @override
  Widget build(BuildContext context) {
    final an = HbcFeedback.klangAn;
    return TextButton.icon(
      onPressed: () async {
        await HbcFeedback.setzeKlang(!an);
        if (!an) HbcFeedback.move();
        if (mounted) setState(() {});
      },
      icon: Icon(
        an ? Icons.volume_up_outlined : Icons.volume_off_outlined,
        size: 16,
      ),
      label: Text(an ? 'Klang an' : 'Klang aus'),
      style: TextButton.styleFrom(foregroundColor: HbcColors.inkMuted),
    );
  }
}
