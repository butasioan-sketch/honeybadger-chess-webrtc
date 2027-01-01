// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'
    show LicenseEntry, LicenseEntryWithLineBreaks, LicenseRegistry, kIsWeb;
import 'package:flutter/services.dart';
import 'aufs_handy_screen.dart';
import 'game_screen.dart';
import 'widgets/chess_board_view.dart' show alleFigurBilder;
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
  await ladeThema();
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
    // Bei Themenwechsel wird die ganze App mit den neuen Farben neu
    // aufgebaut (Schlüssel = Thema).
    return ValueListenableBuilder<HbcThema>(
      valueListenable: hbcThema,
      builder: (context, thema, _) => MaterialApp(
        key: ValueKey(thema),
        title: 'Honey Badger Chess',
        debugShowCheckedModeBanner: false,
        theme: buildHbcTheme(),
        home: const _StartupGate(),
      ),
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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Figurenbilder vorladen, damit das Brett sofort vollständig erscheint.
    for (final b in alleFigurBilder) {
      precacheImage(AssetImage(b), context).ignore();
    }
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
      return Scaffold(backgroundColor: HbcColors.obsidian);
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
            Text(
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
              const _Muenze(),
              const SizedBox(height: 22),
              ShaderMask(
                shaderCallback: (r) => LinearGradient(
                  colors: hbcThema.value == HbcThema.hell
                      ? const [
                          Color(0xFF8A6A1F),
                          Color(0xFFB8891E),
                          Color(0xFF7A5A14),
                        ]
                      : const [
                          Color(0xFFF3D98B),
                          Color(0xFFD4AF37),
                          Color(0xFFF3D98B),
                        ],
                ).createShader(r),
                child: const Text(
                  'HONEY BADGER CHESS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 3,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Schach mit Biss. Direkt von Gerät zu Gerät.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: HbcColors.inkMuted),
              ),
              const SizedBox(height: 32),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 380),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      _MenuRow(
                        icon: Icons.psychology_outlined,
                        label: 'Gegen den Dachs',
                        hinweis: 'Gegen den Computer · 3 Stärken',
                        onTap: () => _openGame(context, true),
                      ),
                      const SizedBox(height: 12),
                      _MenuRow(
                        icon: Icons.people_outline,
                        label: 'Zu zweit',
                        hinweis: 'Ein Gerät, abwechselnd ziehen',
                        onTap: () => _openGame(context, false),
                      ),
                      const SizedBox(height: 12),
                      _MenuRow(
                        icon: Icons.lock_outline,
                        label: 'Online – direkt',
                        hinweis:
                            'Ohne Server und Konto, Ende-zu-Ende verschlüsselt',
                        onTap: () => _openConnection(context),
                      ),
                      const SizedBox(height: 12),
                      _MenuRow(
                        icon: Icons.key_outlined,
                        label: 'Geheimbotschaft',
                        hinweis: 'Text als Schachpartie verstecken',
                        onTap: () => _openCipher(context),
                      ),
                      if (kIsWeb) ...[
                        const SizedBox(height: 12),
                        _MenuRow(
                          icon: Icons.install_mobile,
                          label: 'Aufs Handy holen',
                          hinweis: 'Android-App oder als App auf dem iPhone',
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const AufsHandyScreen(),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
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
                  const ThemaSchalter(),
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

/// Endlos laufende Zier-Animationen (Münze). In Tests aus
/// (test/flutter_test_config.dart), sonst wartet pumpAndSettle ewig.
bool hbcDauerAnimationen = true;

/// Logo-Münze mit warmem Honig-Schein, atmet ganz leicht (aus, wenn das
/// System „Bewegung reduzieren“ meldet).
class _Muenze extends StatefulWidget {
  const _Muenze();

  @override
  State<_Muenze> createState() => _MuenzeState();
}

class _MuenzeState extends State<_Muenze> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
    value: 0.5,
  );

  @override
  void initState() {
    super.initState();
    if (hbcDauerAnimationen) _c.repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, kind) {
        final w = still ? 0.5 : Curves.easeInOut.transform(_c.value);
        return Container(
          width: 168,
          height: 168,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color.lerp(
                  const Color(0x33D4AF37),
                  const Color(0x66D4AF37),
                  w,
                )!,
                blurRadius: 40 + 20 * w,
                spreadRadius: 2 + 4 * w,
              ),
            ],
          ),
          child: kind,
        );
      },
      child: Semantics(
        label: 'Logo: Honigdachs vor einem Schach-Springer',
        image: true,
        child: Image.asset(
          'assets/brand/muenze_400.webp',
          width: 168,
          height: 168,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}

/// Menü-Karte: Symbol, Name, ein Satz Erklärung. Goldkante wie die Münze.
class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String hinweis;
  final VoidCallback onTap;

  const _MenuRow({
    required this.icon,
    required this.label,
    required this.hinweis,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        splashColor: const Color(0x33D4AF37),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: hbcThema.value == HbcThema.hell
                  ? const [Color(0xFFFFFDF8), Color(0xFFF4EADA)]
                  : const [Color(0xFF1E1A14), Color(0xFF12100C)],
            ),
            border: Border.all(color: const Color(0x66D4AF37)),
            boxShadow: hbcThema.value == HbcThema.hell
                ? const [
                    BoxShadow(
                      color: Color(0x1A5A3A10),
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFF3D98B), Color(0xFF8A6A1F)],
                  ),
                ),
                child: Icon(icon, color: const Color(0xFF14110D), size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: HbcColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hinweis,
                      style: TextStyle(fontSize: 13, color: HbcColors.inkMuted),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Color(0xFFD4AF37),
                size: 22,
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
