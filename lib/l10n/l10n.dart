// Zugang zu den übersetzten Texten der App.
//
// Texte stehen in lib/l10n/app_<sprache>.arb (Vorlage: app_de.arb). Daraus
// erzeugt `flutter gen-l10n` (läuft auch bei `flutter pub get`) die Datei
// app_localizations.dart mit der Klasse [AppLocalizations].
//
// Zwei Wege an die Texte:
//  * in Widgets: `context.l10n.startTitle` (= AppLocalizations.of(context));
//  * ohne BuildContext (Dienste, Fehlermeldungen, Screenreader-Ansagen):
//    der globale Getter [tr]. Ihn setzt der `builder` der MaterialApp bei
//    jedem Aufbau auf die gerade angezeigte Sprache (siehe main.dart).
//    Vor dem ersten Aufbau und in reinen Dart-Tests gilt Deutsch.
import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

AppLocalizations _aktuell = lookupAppLocalizations(const Locale('de'));

/// Texte in der aktuellen App-Sprache, für Code ohne BuildContext.
AppLocalizations get tr => _aktuell;

/// Setzt die Sprache für [tr]. Aufruf nur aus dem MaterialApp-`builder`
/// (und in Tests).
void setzeAktuelleSprache(AppLocalizations l) => _aktuell = l;

extension HbcL10n on BuildContext {
  /// Kurzform für `AppLocalizations.of(context)`.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
