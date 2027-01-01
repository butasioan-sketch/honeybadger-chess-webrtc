import 'dart:async';

import 'package:honey_badger_chess/main.dart';

/// Gilt für alle Tests: Zier-Animationen aus, damit pumpAndSettle endet.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  hbcDauerAnimationen = false;
  await testMain();
}
