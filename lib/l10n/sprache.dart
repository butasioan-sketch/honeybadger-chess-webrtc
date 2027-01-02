// App-Sprache: Gerätesprache oder gespeicherte Wahl des Nutzers.
//
// [hbcSprache] funktioniert wie `hbcThema` (lib/ui/hbc_theme.dart): ein
// ValueNotifier, auf den die MaterialApp hört. null = Gerätesprache.
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_localizations.dart';

/// Gewählte Sprache; null = wie das Gerät.
final ValueNotifier<Locale?> hbcSprache = ValueNotifier(null);

const String _spracheSchluessel = 'hbc_sprache';

/// Gespeicherte Wahl laden (vor runApp). Unbekannte Codes = Gerätesprache.
Future<void> ladeSprache() async {
  String? code;
  try {
    code = (await SharedPreferences.getInstance()).getString(
      _spracheSchluessel,
    );
  } catch (_) {}
  hbcSprache.value = code == null ? null : _unterstuetzt(_alsLocale(code));
}

/// Sprache wählen und speichern; null = zurück zur Gerätesprache.
Future<void> setzeSprache(Locale? sprache) async {
  hbcSprache.value = sprache;
  try {
    final p = await SharedPreferences.getInstance();
    if (sprache == null) {
      await p.remove(_spracheSchluessel);
    } else {
      await p.setString(_spracheSchluessel, sprache.toLanguageTag());
    }
  } catch (_) {}
}

Locale _alsLocale(String tag) {
  final teile = tag.split(RegExp('[-_]'));
  if (teile.length >= 2 && teile[1].length == 4) {
    return Locale.fromSubtags(languageCode: teile[0], scriptCode: teile[1]);
  }
  return Locale(teile[0], teile.length >= 2 ? teile[1] : null);
}

/// Alte bzw. abweichende Sprachcodes, die Geräte melden.
const Map<String, String> _alias = {
  'iw': 'he', // Hebräisch (altes Android)
  'in': 'id', // Indonesisch (altes Android)
  'tl': 'fil', // Tagalog → Filipino
  'no': 'nb', // Norwegisch → Bokmål
  'nn': 'nb', // Nynorsk → Bokmål (nächstliegend)
};

/// Passende unterstützte Sprache zu [gewuenscht] oder null.
/// Reihenfolge: genau gleich → gleiche Sprache + Schrift → gleiche Sprache.
Locale? _unterstuetzt(Locale gewuenscht) {
  final sprache = _alias[gewuenscht.languageCode] ?? gewuenscht.languageCode;
  const alle = AppLocalizations.supportedLocales;
  for (final l in alle) {
    if (l.languageCode == sprache &&
        l.scriptCode == gewuenscht.scriptCode &&
        l.countryCode == gewuenscht.countryCode) {
      return l;
    }
  }
  if (gewuenscht.scriptCode != null) {
    for (final l in alle) {
      if (l.languageCode == sprache && l.scriptCode == gewuenscht.scriptCode) {
        return l;
      }
    }
  }
  for (final l in alle) {
    if (l.languageCode == sprache &&
        l.scriptCode == null &&
        l.countryCode == null) {
      return l;
    }
  }
  for (final l in alle) {
    if (l.languageCode == sprache) return l;
  }
  return null;
}

/// Für `MaterialApp.localeListResolutionCallback`: die erste Gerätesprache,
/// die die App kann (deutschsprachige Geräte also Deutsch), sonst Englisch.
Locale waehleSprache(List<Locale>? geraet, Iterable<Locale> _) {
  for (final g in geraet ?? const <Locale>[]) {
    final treffer = _unterstuetzt(g);
    if (treffer != null) return treffer;
  }
  return const Locale('en');
}

/// Name jeder Sprache in ihrer eigenen Sprache (Eigenname) und auf
/// Englisch (für die Suche). Enthält alle geplanten Sprachen; angezeigt
/// werden nur die, für die es eine ARB-Datei gibt.
const Map<String, (String, String)> sprachNamen = {
  'de': ('Deutsch', 'German'),
  'en': ('English', 'English'),
  'fr': ('Français', 'French'),
  'es': ('Español', 'Spanish'),
  'it': ('Italiano', 'Italian'),
  'pt': ('Português', 'Portuguese'),
  'nl': ('Nederlands', 'Dutch'),
  'pl': ('Polski', 'Polish'),
  'ro': ('Română', 'Romanian'),
  'el': ('Ελληνικά', 'Greek'),
  'cs': ('Čeština', 'Czech'),
  'sk': ('Slovenčina', 'Slovak'),
  'hu': ('Magyar', 'Hungarian'),
  'bg': ('Български', 'Bulgarian'),
  'hr': ('Hrvatski', 'Croatian'),
  'sl': ('Slovenščina', 'Slovenian'),
  'sr': ('Српски', 'Serbian'),
  'lt': ('Lietuvių', 'Lithuanian'),
  'lv': ('Latviešu', 'Latvian'),
  'et': ('Eesti', 'Estonian'),
  'fi': ('Suomi', 'Finnish'),
  'sv': ('Svenska', 'Swedish'),
  'da': ('Dansk', 'Danish'),
  'nb': ('Norsk bokmål', 'Norwegian'),
  'ga': ('Gaeilge', 'Irish'),
  'tr': ('Türkçe', 'Turkish'),
  'ru': ('Русский', 'Russian'),
  'uk': ('Українська', 'Ukrainian'),
  'ar': ('العربية', 'Arabic'),
  'fa': ('فارسی', 'Persian'),
  'he': ('עברית', 'Hebrew'),
  'ur': ('اردو', 'Urdu'),
  'hi': ('हिन्दी', 'Hindi'),
  'bn': ('বাংলা', 'Bengali'),
  'zh': ('中文', 'Chinese'),
  'ja': ('日本語', 'Japanese'),
  'ko': ('한국어', 'Korean'),
  'id': ('Bahasa Indonesia', 'Indonesian'),
  'vi': ('Tiếng Việt', 'Vietnamese'),
  'th': ('ไทย', 'Thai'),
  'sw': ('Kiswahili', 'Swahili'),
  'fil': ('Filipino', 'Filipino'),
  'ms': ('Bahasa Melayu', 'Malay'),
};

/// Eigenname einer Sprache, z. B. „Français“; unbekannt = Sprachcode.
String eigenname(Locale l) =>
    sprachNamen[l.languageCode]?.$1 ?? l.toLanguageTag();
