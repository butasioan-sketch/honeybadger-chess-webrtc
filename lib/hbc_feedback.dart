import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Die Klänge der App. Alle werden von `tool/klaenge_erzeugen.py` aus reiner
/// Mathematik erzeugt (keine fremden Samples, Lizenz wie das Repo).
enum HbcKlang {
  zug('sounds/zug.wav'),
  schlagen('sounds/schlagen.wav'),
  schach('sounds/schach.wav'),
  ende('sounds/ende.wav'),
  siegelOk('sounds/siegel_ok.wav'),
  siegelFalsch('sounds/siegel_falsch.wav');

  final String asset;
  const HbcKlang(this.asset);
}

/// Spielt einen Klang ab. Austauschbar, damit Tests ohne Audio-Gerät laufen.
typedef KlangSpieler = void Function(HbcKlang klang);

void _audioSpieler(HbcKlang klang) {
  final p = AudioPlayer();
  p.onPlayerComplete.first.then((_) => p.dispose());
  p
      .play(AssetSource(klang.asset), mode: PlayerMode.lowLatency, volume: 0.9)
      .catchError((Object _) => p.dispose());
}

const _klangPrefsKey = 'klang_an';

/// Zentrales Zug-Feedback (Klang + Haptik) - eine Stelle statt verstreuter
/// Aufrufe in jedem Screen, damit sich alle Ereignisse gleich anfühlen.
/// Klangidee „Holz und Messing“: Zug = Holzfigur auf Holz, Schlagen = zwei
/// Figuren stoßen aneinander, Schach = kleine Messingglocke, Ende = Akkord.
class HbcFeedback {
  HbcFeedback._();

  /// Alles an/aus (Klang und Haptik), z. B. für Tests.
  static bool enabled = true;

  /// Nur der Klang; Haptik bleibt. Wird gespeichert (Menü „Klang“).
  static bool klangAn = true;

  /// In Tests durch eine Aufzeichnung ersetzbar.
  static KlangSpieler spieler = _audioSpieler;

  static Future<void> ladeEinstellung() async {
    final prefs = await SharedPreferences.getInstance();
    klangAn = prefs.getBool(_klangPrefsKey) ?? true;
  }

  static Future<void> setzeKlang(bool an) async {
    klangAn = an;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_klangPrefsKey, an);
  }

  static void _spiele(HbcKlang k) {
    if (!klangAn) return;
    try {
      spieler(k);
    } catch (_) {
      // Kein Audio verfügbar (z. B. Browser ohne Freigabe): still weiter.
    }
  }

  /// Normaler, nicht schlagender Zug.
  static void move() {
    if (!enabled) return;
    HapticFeedback.selectionClick();
    _spiele(HbcKlang.zug);
  }

  /// Ein Zug, der eine gegnerische Figur schlägt - spürbar stärker.
  static void capture() {
    if (!enabled) return;
    HapticFeedback.mediumImpact();
    _spiele(HbcKlang.schlagen);
  }

  /// Zug versetzt den Gegner in Schach.
  static void check() {
    if (!enabled) return;
    HapticFeedback.heavyImpact();
    _spiele(HbcKlang.schach);
  }

  /// Partie endet (Matt, Patt, Remis, Aufgabe, Verbindungsabbruch).
  static void gameEnd() {
    if (!enabled) return;
    HapticFeedback.heavyImpact();
    _spiele(HbcKlang.ende);
  }

  /// P2P-Sicherheitscode wurde bestätigt - Kanal gilt jetzt als sicher.
  static void fingerprintConfirmed() {
    if (!enabled) return;
    HapticFeedback.mediumImpact();
    _spiele(HbcKlang.siegelOk);
  }

  /// P2P-Sicherheitscode stimmte NICHT überein - Warnereignis.
  static void fingerprintRejected() {
    if (!enabled) return;
    HapticFeedback.vibrate();
    _spiele(HbcKlang.siegelFalsch);
  }
}
