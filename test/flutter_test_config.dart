import 'dart:async';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/l10n/l10n.dart';
import 'package:honey_badger_chess/l10n/sprache.dart';
import 'package:honey_badger_chess/main.dart';
import 'package:honey_badger_chess/update/update_hinweis.dart';

/// Gilt für alle Tests: Zier-Animationen aus, damit pumpAndSettle endet.
/// Testsprache ist Deutsch (Gerätesprache im Test = de), damit die
/// bestehenden Tests ihre deutschen Texte finden. Tests für andere
/// Sprachen setzen die Sprache selbst (test/sprachen_test.dart).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  hbcDauerAnimationen = false;
  // Keine echte Update-Prüfung im Test (update_test.dart nutzt Fakes).
  hbcUpdatePruefer = null;
  final dispatcher =
      TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher;
  setUp(() {
    dispatcher.localeTestValue = const Locale('de');
    dispatcher.localesTestValue = const [Locale('de')];
    hbcSprache.value = null;
    setzeAktuelleSprache(lookupAppLocalizations(const Locale('de')));
  });
  await testMain();
}
