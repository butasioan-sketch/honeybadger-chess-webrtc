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
import 'l10n/l10n.dart';
import 'l10n/sprache.dart';
import 'connection_screen.dart';
import 'cipher_screen.dart';
import 'legal_screen.dart';
import 'onboarding_prefs.dart';
import 'onboarding_screen.dart';
import 'sprachwahl_sheet.dart';
import 'support_url.dart';
import 'teilen_sheet.dart';
import 'ui/hbc_theme.dart';
import 'update/update_hinweis.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(_schriftLizenzen);
  // Vor dem ersten Bild laden, damit der Schalter gleich richtig steht.
  await HbcFeedback.ladeEinstellung();
  await ladeThema();
  await ladeSprache();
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
    // aufgebaut (Schlüssel = Thema). Sprachwechsel baut nur neu auf.
    return ListenableBuilder(
      listenable: Listenable.merge([hbcThema, hbcSprache]),
      builder: (context, _) => MaterialApp(
        key: ValueKey(hbcThema.value),
        onGenerateTitle: (context) => context.l10n.appTitle,
        debugShowCheckedModeBanner: false,
        theme: buildHbcTheme(),
        // Sprache: gespeicherte Wahl, sonst die erste Gerätesprache, die
        // die App kann, sonst Englisch (lib/l10n/sprache.dart).
        locale: hbcSprache.value,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        localeListResolutionCallback: waehleSprache,
        // Texte für Code ohne BuildContext ([tr]) auf die angezeigte
        // Sprache stellen. Arabisch, Persisch, Hebräisch und Urdu spiegeln
        // sich über Directionality von selbst; das Brett bleibt LTR
        // (widgets/chess_board_view.dart).
        builder: (context, child) {
          setzeAktuelleSprache(AppLocalizations.of(context));
          // Android-APK: beim Start und beim Zurückkehren prüfen, ob eine
          // neuere Version bereitsteht (lib/update/update_pruefung.dart).
          return UpdateWaechter(child: child ?? const SizedBox.shrink());
        },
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
            Text(
              ctx.l10n.supportTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              ctx.l10n.supportBody,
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
                final l = ctx.l10n;
                var ok = true;
                try {
                  await Clipboard.setData(ClipboardData(text: supportLink));
                } catch (_) {
                  ok = false;
                }
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(ok ? l.linkCopied : l.copyFailedSelectLink),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.copy, size: 18),
              label: Text(ctx.l10n.copyLink),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final haupt = <_Kachel>[
      _Kachel(
        Icons.psychology_outlined,
        l.startVsBadger,
        l.startVsBadgerHint,
        () => _openGame(context, true),
      ),
      _Kachel(
        Icons.people_outline,
        l.startTwoPlayers,
        l.startTwoPlayersHint,
        () => _openGame(context, false),
      ),
      _Kachel(
        Icons.lock_outline,
        l.startOnline,
        l.startOnlineHint,
        () => _openConnection(context),
      ),
      _Kachel(
        Icons.key_outlined,
        l.cipherTitle,
        l.startCipherHint,
        () => _openCipher(context),
      ),
      if (kIsWeb)
        _Kachel(
          Icons.install_mobile,
          l.getOnPhoneTitle,
          l.getOnPhoneHint,
          () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const AufsHandyScreen())),
        ),
    ];
    final klein = <_Kachel>[
      _Kachel(
        Icons.share_outlined,
        l.startShare,
        null,
        () => showTeilenSheet(context),
      ),
      // Ausgeblendet, solange support_url.dart den Platzhalter enthält.
      if (istSupportUrlGesetzt(supportLink))
        _Kachel(
          Icons.favorite_border,
          l.startSupport,
          null,
          () => _showSupportSheet(context),
        ),
      _Kachel(
        hbcThema.value == HbcThema.hell
            ? Icons.dark_mode_outlined
            : Icons.light_mode_outlined,
        hbcThema.value == HbcThema.hell ? l.themeDark : l.themeLight,
        null,
        () => setzeThema(
          hbcThema.value == HbcThema.hell ? HbcThema.dunkel : HbcThema.hell,
        ),
      ),
      _Kachel(
        HbcFeedback.klangAn
            ? Icons.volume_up_outlined
            : Icons.volume_off_outlined,
        HbcFeedback.klangAn ? l.soundOn : l.soundOff,
        null,
        () async {
          final an = HbcFeedback.klangAn;
          await HbcFeedback.setzeKlang(!an);
          if (!an) HbcFeedback.move();
          (context as Element).markNeedsBuild();
        },
      ),
      // Sprache: durchsuchbare Liste, jede Sprache im eigenen Namen.
      _Kachel(
        Icons.translate,
        l.languageTitle,
        null,
        () => showSprachwahlSheet(context),
      ),
      _Kachel(
        Icons.gavel_outlined,
        l.legalTitle,
        null,
        () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const LegalScreen())),
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) => _Startseite(
            breite: c.maxWidth,
            hoehe: c.maxHeight,
            haupt: haupt,
            klein: klein,
          ),
        ),
      ),
    );
  }
}

/// Eine Kachel der Startseite.
class _Kachel {
  final IconData icon;
  final String label;
  final String? hinweis;
  final VoidCallback onTap;
  const _Kachel(this.icon, this.label, this.hinweis, this.onTap);
}

/// Startseite als Kacheln, die sich jedem Bildschirm anpassen: alles auf
/// einen Blick, ohne Scrollen (nur bei extrem kleinen Fenstern scrollbar).
class _Startseite extends StatelessWidget {
  final double breite, hoehe;
  final List<_Kachel> haupt, klein;
  const _Startseite({
    required this.breite,
    required this.hoehe,
    required this.haupt,
    required this.klein,
  });

  @override
  Widget build(BuildContext context) {
    const rand = 16.0, luecke = 12.0;
    final nutz = (breite - 2 * rand).clamp(0.0, 1100.0);
    final quer = breite > hoehe * 1.25; // Querformat / Desktop
    final schrift = MediaQuery.textScalerOf(context).scale(1);
    var spalten = nutz >= 900
        ? haupt.length.clamp(1, 5)
        : nutz >= 560
        ? 3
        : 2;
    // Große Systemschrift: größere, dafür weniger Waben je Reihe.
    if (schrift > 1.3) spalten = (spalten - 1).clamp(1, 5);

    // Kopf: Münze + Titel, schrumpft mit der Höhe.
    final muenze = (hoehe * (quer ? 0.18 : 0.15)).clamp(52.0, 150.0);
    final kopf = muenze + 74;
    final kleinH = (hoehe * 0.11).clamp(62.0, 84.0);
    // Kleine Kacheln: eine Reihe, solange jede mindestens 70 px breit ist,
    // sonst zwei flachere Reihen (z. B. 3 + 3 auf dem Handy) – damit auch
    // lange Übersetzungen („Rechtliches“, „Sprache“ …) lesbar bleiben.
    final kleinReihen = nutz / klein.length >= 70 ? 1 : 2;
    final proReihe = (klein.length / kleinReihen).ceil();
    final reiheH = kleinReihen == 1
        ? kleinH
        : (kleinH * 0.75).clamp(52.0, 64.0);
    final kleinGesamt = kleinReihen * reiheH + (kleinReihen - 1) * 8;
    // 16 px Reserve für Schrift-Rundungen und große Systemschrift.
    final rest = hoehe - kopf - kleinGesamt - 3 * luecke - 2 * rand - 16;
    final passt = _Waben.wabenHoehe(haupt.length, spalten, nutz, rest) >= 108;
    final inhalt = Padding(
      padding: const EdgeInsets.all(rand),
      child: Center(
        child: SizedBox(
          width: nutz,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Muenze(groesse: muenze),
              const SizedBox(height: 10),
              const _Titel(),
              const SizedBox(height: luecke * 2),
              _Waben(
                kacheln: haupt,
                spalten: spalten,
                breite: nutz,
                hoehe: passt ? rest : 360,
              ),
              const SizedBox(height: luecke),
              for (var z = 0; z < kleinReihen; z++) ...[
                if (z > 0) const SizedBox(height: 8),
                SizedBox(
                  height: reiheH,
                  child: Row(
                    children: [
                      for (
                        var i = z * proReihe;
                        i < klein.length && i < (z + 1) * proReihe;
                        i++
                      ) ...[
                        if (i > z * proReihe) const SizedBox(width: 8),
                        Expanded(child: _KleineKachel(klein[i])),
                      ],
                      // Letzte Reihe kürzer: gleich breite Kacheln behalten.
                      for (
                        var i = klein.length;
                        i < (z + 1) * proReihe && z == kleinReihen - 1;
                        i++
                      ) ...[
                        const SizedBox(width: 8),
                        const Expanded(child: SizedBox.shrink()),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    // Immer volle Höhe; scrollt nur, falls es wirklich nicht passt.
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: hoehe),
        child: Center(child: inhalt),
      ),
    );
  }
}

class _Titel extends StatelessWidget {
  const _Titel();

  @override
  Widget build(BuildContext context) {
    final hell = hbcThema.value == HbcThema.hell;
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (r) => LinearGradient(
            colors: hell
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
          child: const FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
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
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.startTagline,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: HbcColors.inkMuted),
        ),
      ],
    );
  }
}

BoxDecoration _kachelDeko() {
  final hell = hbcThema.value == HbcThema.hell;
  return BoxDecoration(
    borderRadius: BorderRadius.circular(16),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: hell
          ? const [Color(0xFFFFFDF8), Color(0xFFF4EADA)]
          : const [Color(0xFF1E1A14), Color(0xFF12100C)],
    ),
    border: Border.all(color: const Color(0x66D4AF37)),
    boxShadow: hell
        ? const [
            BoxShadow(
              color: Color(0x1A5A3A10),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ]
        : null,
  );
}

/// Kleine Kachel: Symbol über kurzem Wort (Teilen, Klang, Thema …).
class _KleineKachel extends StatelessWidget {
  final _Kachel k;
  const _KleineKachel(this.k);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: k.label,
      onTap: k.onTap,
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: k.onTap,
          borderRadius: BorderRadius.circular(14),
          child: Ink(
            decoration: _kachelDeko().copyWith(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(k.icon, color: HbcColors.gold, size: 22),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      k.label,
                      style: TextStyle(fontSize: 12, color: HbcColors.ink),
                    ),
                  ),
                ),
              ],
            ),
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
  final double groesse;
  const _Muenze({this.groesse = 168});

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
          width: widget.groesse,
          height: widget.groesse,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color.lerp(
                  const Color(0x33D4AF37),
                  const Color(0x66D4AF37),
                  w,
                )!,
                blurRadius: (40 + 20 * w) * widget.groesse / 168,
                spreadRadius: 2 + 4 * w,
              ),
            ],
          ),
          child: kind,
        );
      },
      child: Semantics(
        label: context.l10n.logoSemantics,
        image: true,
        child: Image.asset(
          'assets/brand/muenze_400.webp',
          width: widget.groesse,
          height: widget.groesse,
          filterQuality: FilterQuality.medium,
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
      label: Text(an ? context.l10n.soundOn : context.l10n.soundOff),
      style: TextButton.styleFrom(foregroundColor: HbcColors.inkMuted),
    );
  }
}

/// Bienenwabe: Reihen abwechselnd mit [spalten] und [spalten]−1 Sechsecken,
/// versetzt wie echte Waben. Größe so, dass alles in [hoehe] passt.
class _Waben extends StatelessWidget {
  final List<_Kachel> kacheln;
  final int spalten;
  final double breite, hoehe;
  const _Waben({
    required this.kacheln,
    required this.spalten,
    required this.breite,
    required this.hoehe,
  });

  static const double luecke = 8;
  static const double verhaeltnis = 1.1547; // Höhe/Breite, Spitze oben

  /// Reihen: abwechselnd volle und um eins kürzere Reihen (echte Wabe,
  /// z. B. 2-1-2 oder 3-2). Geht das nicht auf (4 Kacheln → 2-1-1), gleich
  /// lange Reihen, jede zweite um eine halbe Wabe versetzt.
  static List<int> reihen(int n, int spalten) {
    if (spalten >= n) return [n];
    if (spalten > 1) {
      final r = <int>[];
      var rest = n;
      var voll = true;
      while (rest > 0) {
        final soll = voll ? spalten : spalten - 1;
        if (rest < soll) break;
        r.add(soll);
        rest -= soll;
        voll = !voll;
      }
      if (rest == 0) return r;
    }
    final pro = spalten > 1 ? (spalten - 1).clamp(1, spalten) : 1;
    final breit = n <= spalten * 2 && spalten > 1 ? (n / 2).ceil() : pro;
    return [for (var i = 0; i < n; i += breit) (n - i).clamp(0, breit)];
  }

  /// Gleich lange Reihen brauchen einen Versatz (halbe Wabe).
  static bool versetzt(List<int> r) =>
      r.length > 1 && r.every((k) => k == r.first);

  /// Breite eines Sechsecks, das in Breite und Höhe passt.
  static double wabenBreite(int n, int spalten, double breite, double hoehe) {
    final r = reihen(n, spalten);
    final maxProReihe = r.reduce((a, b) => a > b ? a : b);
    final extra = versetzt(r) ? 0.5 : 0.0;
    final nachBreite =
        (breite - (maxProReihe - 1) * luecke) / (maxProReihe + extra);
    // Einzelreihe (Desktop): Zickzack braucht eine halbe Wabe extra Höhe.
    final hFaktor = r.length == 1
        ? verhaeltnis * 1.5
        : verhaeltnis * (1 + 0.75 * (r.length - 1));
    final nachHoehe = (hoehe - (r.length - 1) * luecke * 0.5) / hFaktor;
    return nachBreite < nachHoehe ? nachBreite : nachHoehe;
  }

  static double wabenHoehe(int n, int spalten, double breite, double hoehe) =>
      wabenBreite(n, spalten, breite, hoehe) * verhaeltnis;

  @override
  Widget build(BuildContext context) {
    final r = reihen(kacheln.length, spalten);
    final w = wabenBreite(
      kacheln.length,
      spalten,
      breite,
      hoehe,
    ).clamp(90.0, 230.0);
    final h = w * verhaeltnis;
    final kinder = <Widget>[];
    var i = 0;
    double hoeheGesamt = 0;
    if (r.length == 1) {
      // Eine Reihe: Zickzack (jede zweite Wabe eine halbe Höhe tiefer).
      final n = r.first;
      final gesamt = n * w + (n - 1) * (luecke - w * 0.0);
      final start = (breite - gesamt) / 2;
      for (var k = 0; k < n; k++) {
        kinder.add(
          Positioned(
            left: start + k * (w + luecke),
            top: k.isOdd ? h * 0.5 : 0,
            width: w,
            height: h,
            child: _Wabe(kacheln[i++]),
          ),
        );
      }
      hoeheGesamt = h * 1.5;
    } else {
      var y = 0.0;
      final mitVersatz = versetzt(r);
      for (var z = 0; z < r.length; z++) {
        final anzahl = r[z];
        final gesamt = anzahl * w + (anzahl - 1) * luecke;
        // Gleich lange Reihen: abwechselnd eine Viertelwabe links/rechts,
        // zusammen der halbe Wabenversatz.
        final versatz = mitVersatz ? (z.isEven ? -1 : 1) * (w + luecke) / 4 : 0;
        final start = (breite - gesamt) / 2 + versatz;
        for (var k = 0; k < anzahl; k++) {
          kinder.add(
            Positioned(
              left: start + k * (w + luecke),
              top: y,
              width: w,
              height: h,
              child: _Wabe(kacheln[i++]),
            ),
          );
        }
        y += h * 0.75 + luecke * 0.5;
      }
      hoeheGesamt = y - h * 0.75 - luecke * 0.5 + h;
    }
    return SizedBox(
      width: breite,
      height: hoeheGesamt,
      child: Stack(clipBehavior: Clip.none, children: kinder),
    );
  }
}

/// Sechseck (Spitze oben) als Pfad.
Path _sechseck(Size s) {
  final w = s.width, h = s.height;
  return Path()
    ..moveTo(w / 2, 0)
    ..lineTo(w, h * 0.25)
    ..lineTo(w, h * 0.75)
    ..lineTo(w / 2, h)
    ..lineTo(0, h * 0.75)
    ..lineTo(0, h * 0.25)
    ..close();
}

class _SechseckClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => _sechseck(size);
  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _SechseckRand extends CustomPainter {
  final bool hell;
  _SechseckRand(this.hell);
  @override
  void paint(Canvas canvas, Size size) {
    final p = _sechseck(
      Size(size.width - 3, size.height - 3),
    ).shift(const Offset(1.5, 1.5));
    canvas.drawPath(
      p,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = hell ? const Color(0x99B8891E) : const Color(0x88D4AF37),
    );
  }

  @override
  bool shouldRepaint(covariant _SechseckRand alt) => alt.hell != hell;
}

/// Eine Wabe: Sechseck mit Goldkante, Medaillon, Name, kurzer Satz.
class _Wabe extends StatelessWidget {
  final _Kachel k;
  const _Wabe(this.k);

  @override
  Widget build(BuildContext context) {
    final hell = hbcThema.value == HbcThema.hell;
    return Semantics(
      button: true,
      label: k.label,
      hint: k.hinweis,
      onTap: k.onTap,
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth;
          final symbol = (w * 0.30).clamp(30.0, 58.0);
          final mitHinweis = w >= 150 && k.hinweis != null;
          return CustomPaint(
            foregroundPainter: _SechseckRand(hell),
            child: ClipPath(
              clipper: _SechseckClipper(),
              child: Material(
                color: Colors.transparent,
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: hell
                          ? const [Color(0xFFFFFDF8), Color(0xFFF1E3C8)]
                          : const [Color(0xFF241E15), Color(0xFF110F0B)],
                    ),
                  ),
                  child: InkWell(
                    onTap: k.onTap,
                    splashColor: const Color(0x44D4AF37),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * 0.10,
                        vertical: w * 0.22,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: symbol,
                            height: symbol,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFFF3D98B), Color(0xFF8A6A1F)],
                              ),
                            ),
                            child: Icon(
                              k.icon,
                              color: const Color(0xFF14110D),
                              size: symbol * 0.52,
                            ),
                          ),
                          SizedBox(height: w * 0.05),
                          // Gleiche Schriftgröße in allen Waben (aus der
                          // Wabenbreite), notfalls zweizeilig.
                          Text(
                            k.label,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: (w * 0.095).clamp(12.0, 16.0),
                              height: 1.15,
                              fontWeight: FontWeight.w700,
                              color: HbcColors.ink,
                            ),
                          ),
                          if (mitHinweis) ...[
                            const SizedBox(height: 2),
                            Flexible(
                              child: Text(
                                k.hinweis!,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  height: 1.2,
                                  color: HbcColors.inkMuted,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
