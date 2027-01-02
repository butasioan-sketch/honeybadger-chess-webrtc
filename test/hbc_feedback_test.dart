import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:honey_badger_chess/hbc_feedback.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<HbcKlang> gespielt;

  setUp(() {
    gespielt = [];
    HbcFeedback.enabled = true;
    HbcFeedback.klangAn = true;
    HbcFeedback.spieler = gespielt.add;
  });

  test('jedes Ereignis hat seinen eigenen Klang', () {
    HbcFeedback.move();
    HbcFeedback.capture();
    HbcFeedback.check();
    HbcFeedback.gameEnd();
    HbcFeedback.fingerprintConfirmed();
    HbcFeedback.fingerprintRejected();
    expect(gespielt, HbcKlang.values);
  });

  test('Klang aus: nichts wird gespielt', () {
    HbcFeedback.klangAn = false;
    HbcFeedback.move();
    HbcFeedback.check();
    expect(gespielt, isEmpty);
  });

  test('ein kaputter Spieler stoppt das Spiel nicht', () {
    HbcFeedback.spieler = (_) => throw StateError('kein Audio');
    expect(HbcFeedback.move, returnsNormally);
  });

  test('Einstellung wird gespeichert und geladen', () async {
    SharedPreferences.setMockInitialValues({});
    await HbcFeedback.setzeKlang(false);
    HbcFeedback.klangAn = true;
    await HbcFeedback.ladeEinstellung();
    expect(HbcFeedback.klangAn, isFalse);
  });

  test('alle Klangdateien liegen im Repo und sind als Asset eingetragen', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('- assets/sounds/'));
    for (final k in HbcKlang.values) {
      final f = File('assets/${k.asset}');
      expect(f.existsSync(), isTrue, reason: k.asset);
      expect(f.lengthSync(), lessThan(200 * 1024), reason: 'klein halten');
      expect(String.fromCharCodes(f.readAsBytesSync().sublist(0, 4)), 'RIFF');
    }
  });
}
