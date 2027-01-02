// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/l10n.dart';

/// Design-Tokens der App: Obsidian/Gold statt Material-Regenbogen. Jede
/// Modus-Wahl im Menue (lokal, online, Cipher) hatte bisher ihre eigene
/// Material-Farbe (gruen/blau/orange/lila) - das sah nach Bausatz aus,
/// nicht nach einem Siegel. Ab hier gibt es genau eine Akzentfarbe (Gold)
/// plus zwei semantische Farben (Erfolg/Gefahr), die unabhaengig vom Akzent
/// bleiben - keine weitere Farbe wird "einfach so" eingefuehrt.
/// Die zwei Themen der App. Umschalten im Menü (Sonne/Mond), gespeichert.
enum HbcThema { dunkel, hell }

/// Alle Farben eines Themas.
class HbcPalette {
  final Brightness helligkeit;
  final Color obsidian, surface, hairline, gold, goldDim, ink, inkMuted;
  final Color aufGold; // Schrift auf Goldflächen
  // Brett
  final Color feldHell, feldHellTief, feldDunkel, feldDunkelTief;
  final Color rahmenHell, rahmenTief, tisch;
  // Koordinaten (a–h, 1–8) auf hellem bzw. dunklem Feld, je >= 4,5:1.
  final Color schriftAufHell, schriftAufDunkel;
  const HbcPalette({
    required this.helligkeit,
    required this.obsidian,
    required this.surface,
    required this.hairline,
    required this.gold,
    required this.goldDim,
    required this.ink,
    required this.inkMuted,
    required this.aufGold,
    required this.feldHell,
    required this.feldHellTief,
    required this.feldDunkel,
    required this.feldDunkelTief,
    required this.rahmenHell,
    required this.rahmenTief,
    required this.tisch,
    required this.schriftAufHell,
    required this.schriftAufDunkel,
  });
}

/// „Obsidian & Gold“ – nachts, edel.
const HbcPalette paletteDunkel = HbcPalette(
  helligkeit: Brightness.dark,
  obsidian: Color(0xFF0A0A0A),
  surface: Color(0xFF17140F),
  hairline: Color(0xFF2E2A22),
  gold: Color(0xFFC9A227),
  goldDim: Color(0xFF8C7419),
  ink: Color(0xFFF5F3EE),
  inkMuted: Color(0xFFA9A398),
  aufGold: Color(0xFF0A0A0A),
  // Dunkle Felder etwas heller als früher (7A5C3A/634829): Schwarz auf
  // dunklem Feld und die dunkle Figurenkontur brauchen Leuchtdichte
  // >= 0,12 für 3:1 (tool/figuren/kontrast.py). Verlauf flacher.
  feldHell: Color(0xFFD9C7A3),
  feldHellTief: Color(0xFFC7B28B),
  feldDunkel: Color(0xFF8E6C45),
  feldDunkelTief: Color(0xFF85643F),
  rahmenHell: Color(0xFFF3D98B),
  rahmenTief: Color(0xFF8A6A1F),
  tisch: Color(0xFF0A0A0A),
  schriftAufHell: Color(0xFF3A2814),
  schriftAufDunkel: Color(0xFFFFFDF8),
);

/// „Ahorn & Nussbaum“ – hell, freundlich, tagsüber.
const HbcPalette paletteHell = HbcPalette(
  helligkeit: Brightness.light,
  obsidian: Color(0xFFF6EFE3),
  surface: Color(0xFFFFFBF4),
  hairline: Color(0xFFE2D5BE),
  gold: Color(0xFF9A7414),
  goldDim: Color(0xFFC9A227),
  ink: Color(0xFF221B12),
  inkMuted: Color(0xFF6A5F4F),
  aufGold: Color(0xFFFFFFFF),
  // Dunkle Felder etwas tiefer als früher (B9875A/A3724A): hell/dunkel
  // klarer getrennt, Verlauf flacher (Koordinaten bleiben lesbar).
  feldHell: Color(0xFFF3E3C3),
  feldHellTief: Color(0xFFE8D3AB),
  feldDunkel: Color(0xFFAE7C50),
  feldDunkelTief: Color(0xFFA57449),
  rahmenHell: Color(0xFFB07A47),
  rahmenTief: Color(0xFF6E4524),
  tisch: Color(0xFFF6EFE3),
  schriftAufHell: Color(0xFF1A120A),
  schriftAufDunkel: Color(0xFF1A120A),
);

/// Aktuelles Thema; die App baut sich bei Änderung neu auf.
final ValueNotifier<HbcThema> hbcThema = ValueNotifier(HbcThema.dunkel);

const String _themaSchluessel = 'hbc_thema';

/// Gespeichertes Thema laden; beim allerersten Start folgt die App der
/// Einstellung des Geräts (hell/dunkel).
Future<void> ladeThema() async {
  String? wert;
  try {
    wert = (await SharedPreferences.getInstance()).getString(_themaSchluessel);
  } catch (_) {}
  if (wert == 'hell') {
    hbcThema.value = HbcThema.hell;
  } else if (wert == 'dunkel') {
    hbcThema.value = HbcThema.dunkel;
  } else {
    final geraet =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    hbcThema.value = geraet == Brightness.light
        ? HbcThema.hell
        : HbcThema.dunkel;
  }
}

Future<void> setzeThema(HbcThema t) async {
  hbcThema.value = t;
  try {
    await (await SharedPreferences.getInstance()).setString(
      _themaSchluessel,
      t == HbcThema.hell ? 'hell' : 'dunkel',
    );
  } catch (_) {}
}

/// Sonne/Mond-Knopf: wechselt zwischen hell und dunkel.
class ThemaSchalter extends StatelessWidget {
  const ThemaSchalter({super.key});

  @override
  Widget build(BuildContext context) {
    final hell = hbcThema.value == HbcThema.hell;
    return TextButton.icon(
      onPressed: () => setzeThema(hell ? HbcThema.dunkel : HbcThema.hell),
      icon: Icon(
        hell ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
        size: 16,
      ),
      label: Text(hell ? context.l10n.themeDark : context.l10n.themeLight),
      style: TextButton.styleFrom(foregroundColor: HbcColors.gold),
    );
  }
}

HbcPalette get hbcPalette =>
    hbcThema.value == HbcThema.hell ? paletteHell : paletteDunkel;

/// Design-Tokens der App: eine Akzentfarbe (Gold) plus zwei semantische
/// Farben (Erfolg/Gefahr). Die Werte kommen aus dem aktiven Thema.
class HbcColors {
  HbcColors._();

  static Color get obsidian => hbcPalette.obsidian;
  static Color get surface => hbcPalette.surface;
  static Color get hairline => hbcPalette.hairline;

  static Color get gold => hbcPalette.gold;
  static Color get goldDim => hbcPalette.goldDim;

  static Color get ink => hbcPalette.ink;
  static Color get inkMuted => hbcPalette.inkMuted;
  static Color get aufGold => hbcPalette.aufGold;

  static const Color danger = Color(0xFFC1554A);

  /// Erfolgsgrün: im hellen Thema dunkler, damit Schrift darauf/daneben
  /// lesbar bleibt (≥ 4,5:1).
  static Color get success => hbcThema.value == HbcThema.hell
      ? const Color(0xFF2E6B40)
      : const Color(0xFF5FA875);

  /// Ist das helle Thema aktiv?
  static bool get istHell => hbcThema.value == HbcThema.hell;
}

/// Monospace-Textstil fuer alles, was ein Code, Fingerprint oder
/// Geheimtext ist - Einladungs-/Antwort-Codes, den SAS-Fingerprint, die
/// Cipher-Zugfolge. Generic-Family "monospace" statt einer gebuendelten
/// Schriftart, damit kein Font-Asset erfunden werden muss.
TextStyle get hbcMono =>
    TextStyle(fontFamily: 'monospace', color: HbcColors.ink);

ThemeData buildHbcTheme() {
  final p = hbcPalette;
  final base = p.helligkeit == Brightness.dark
      ? ThemeData.dark()
      : ThemeData.light();
  return base.copyWith(
    scaffoldBackgroundColor: HbcColors.obsidian,
    colorScheme: base.colorScheme.copyWith(
      primary: HbcColors.gold,
      onPrimary: HbcColors.aufGold,
      secondary: HbcColors.gold,
      surface: HbcColors.surface,
      error: HbcColors.danger,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: HbcColors.obsidian,
      foregroundColor: HbcColors.ink,
      elevation: 0,
    ),
    textTheme: base.textTheme.apply(
      bodyColor: HbcColors.ink,
      displayColor: HbcColors.ink,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: HbcColors.gold,
        foregroundColor: HbcColors.aufGold,
        disabledBackgroundColor: HbcColors.hairline,
        disabledForegroundColor: HbcColors.inkMuted,
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: HbcColors.ink,
        side: BorderSide(color: HbcColors.hairline),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: HbcColors.gold,
        foregroundColor: HbcColors.aufGold,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: HbcColors.gold),
    ),
    iconTheme: IconThemeData(color: HbcColors.gold),
    dividerColor: HbcColors.hairline,
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: HbcColors.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: HbcColors.gold),
      ),
    ),
  );
}
