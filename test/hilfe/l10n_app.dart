// Testhilfe: MaterialApp mit den Übersetzungen der App.
//
// Bildschirme, die einzeln getestet werden, brauchen die
// AppLocalizations-Delegates, sonst findet `context.l10n` nichts.
// Standard ist Deutsch (die bestehenden Tests prüfen deutsche Texte).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:honey_badger_chess/l10n/l10n.dart';

Widget hbcTestApp({
  required Widget home,
  ThemeData? theme,
  Locale locale = const Locale('de'),
}) {
  return MaterialApp(
    theme: theme,
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, child) {
      setzeAktuelleSprache(AppLocalizations.of(context));
      return child!;
    },
    home: home,
  );
}
