// Update-Prüfung für die Android-APK (Verteilung außerhalb des Play Stores).
//
// Android erlaubt ohne Play Store keine stille Selbstinstallation. Die App
// prüft deshalb nur, ob es eine neuere Version gibt, und bietet dann an, die
// APK im Browser zu öffnen; Android lädt sie, der Nutzer tippt
// „Installieren“. Keine Berechtigung REQUEST_INSTALL_PACKAGES.
//
// Geprüft wird eine kleine Datei auf der EIGENEN Web-Adresse der App
// ([apkVersionUrl]), kein fremder Server. Bewusst nicht /version.json: diese
// Datei schreibt `flutter build web` selbst (und package_info_plus liest sie
// im Web), sie würde unsere Angaben bei jedem Web-Build überschreiben.
//
// Format (web/apk-version.json, erzeugt von tool/version_json.sh):
//   {"version":"1.0.0-beta","build":5,
//    "apk":"https://…/HoneyBadgerChess.apk",
//    "apk_abi":{"1":"https://…/HoneyBadgerChess-32bit.apk",
//               "4":"https://…/HoneyBadgerChess-x86_64.apk"},
//    "sha256":"…","hinweis_de":"…"}
//
// Fehler (kein Netz, Zeitlimit, kaputtes JSON, HTTP-Fehler) führen still zu
// „kein Update“: die Prüfung darf nie abstürzen und nie blockieren.
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

/// Versionsdatei auf der eigenen Web-Adresse der App.
const String apkVersionUrl =
    'https://honey-badger-chess.vercel.app/apk-version.json';

/// Hosts, von denen die App eine APK anbietet (öffentliche GitHub-Releases).
const Set<String> apkHosts = {'github.com'};

/// Größte akzeptierte Versionsdatei (Schutz vor Fehlkonfiguration).
const int maxVersionsDateiBytes = 16 * 1024;

/// Inhalt der Versionsdatei.
@immutable
class ApkVersion {
  final String version;
  final int build;
  final Uri apk;

  /// APK je ABI-Kennziffer (Flutter `--split-per-abi`: 1 = armeabi-v7a,
  /// 2 = arm64-v8a, 4 = x86_64). Fehlt ein Eintrag, gilt [apk].
  final Map<int, Uri> apkNachAbi;
  final String? sha256;

  /// Hinweistexte je Sprachcode (Schlüssel `hinweis_<sprache>` im JSON).
  final Map<String, String> hinweise;

  const ApkVersion({
    required this.version,
    required this.build,
    required this.apk,
    this.apkNachAbi = const {},
    this.sha256,
    this.hinweise = const {},
  });

  /// Liest die Versionsdatei. Gibt null zurück, wenn der Inhalt unbrauchbar
  /// ist (kein JSON, Pflichtfeld fehlt, keine https-Adresse).
  static ApkVersion? ausJson(String text, {Set<String> hosts = apkHosts}) {
    try {
      final daten = jsonDecode(text);
      if (daten is! Map<String, dynamic>) return null;
      final version = daten['version'];
      final build = daten['build'];
      final apk = _httpsAdresse(daten['apk'], hosts);
      if (version is! String || version.isEmpty) return null;
      if (build is! int || build <= 0) return null;
      if (apk == null) return null;
      final abi = <int, Uri>{};
      final roh = daten['apk_abi'];
      if (roh is Map) {
        roh.forEach((k, v) {
          final n = int.tryParse('$k');
          final u = _httpsAdresse(v, hosts);
          if (n != null && u != null) abi[n] = u;
        });
      }
      final hinweise = <String, String>{};
      daten.forEach((k, v) {
        if (k.startsWith('hinweis_') && v is String && v.trim().isNotEmpty) {
          hinweise[k.substring('hinweis_'.length)] = v.trim();
        }
      });
      final sha = daten['sha256'];
      return ApkVersion(
        version: version,
        build: build,
        apk: apk,
        apkNachAbi: abi,
        sha256: sha is String && sha.isNotEmpty ? sha : null,
        hinweise: hinweise,
      );
    } catch (_) {
      return null;
    }
  }

  static Uri? _httpsAdresse(Object? wert, Set<String> hosts) {
    if (wert is! String) return null;
    final u = Uri.tryParse(wert);
    if (u == null || u.scheme != 'https' || !hosts.contains(u.host)) {
      return null;
    }
    return u;
  }
}

/// Ein Update, das dem Nutzer angeboten wird.
@immutable
class UpdateAngebot {
  final ApkVersion neu;

  /// Passende APK für dieses Gerät (gleiche ABI wie die installierte).
  final Uri apk;
  const UpdateAngebot(this.neu, this.apk);
}

/// Liefert den Android-versionCode der installierten App (null = unbekannt).
typedef VersionCodeLeser = Future<int?> Function();

Future<int?> _versionCodeAusPaket() async {
  final info = await PackageInfo.fromPlatform();
  return int.tryParse(info.buildNumber);
}

/// Prüft auf eine neuere Build-Nummer.
///
/// Eine Instanz lebt so lange wie der App-Prozess: der erste Aufruf (App-
/// Start) prüft immer, jeder weitere (App kommt zurück in den Vordergrund)
/// erst nach [abstand]. Das ist gewollt: „bei jedem Start“. „Später“ ([spaeter]) gilt bis zum nächsten Start,
/// weil es nur im Speicher steht.
class UpdatePruefer {
  final Uri adresse;
  final http.Client _client;
  final VersionCodeLeser _versionCode;
  final Duration zeitlimit;
  final Duration abstand;
  final DateTime Function() _uhr;

  DateTime? _letztePruefung;
  int? _spaeterBuild;
  bool _laeuft = false;

  UpdatePruefer({
    Uri? adresse,
    http.Client? client,
    VersionCodeLeser? versionCode,
    this.zeitlimit = const Duration(seconds: 5),
    this.abstand = const Duration(hours: 6),
    DateTime Function()? uhr,
  }) : adresse = adresse ?? Uri.parse(apkVersionUrl),
       _client = client ?? http.Client(),
       _versionCode = versionCode ?? _versionCodeAusPaket,
       _uhr = uhr ?? DateTime.now;

  /// Flutter `--split-per-abi` setzt versionCode = ABI × 1000 + Build
  /// (z. B. 2004 für arm64, Build 4). Verglichen wird nur die Build-Nummer.
  static int buildAusVersionCode(int versionCode) => versionCode % 1000;
  static int abiAusVersionCode(int versionCode) => versionCode ~/ 1000;

  /// Gibt ein Angebot zurück, wenn eine neuere Version bereitsteht, sonst
  /// null. Wirft nie.
  Future<UpdateAngebot?> pruefe() async {
    if (_laeuft) return null;
    final jetzt = _uhr();
    final letzte = _letztePruefung;
    if (letzte != null && jetzt.difference(letzte) < abstand) return null;
    _laeuft = true;
    try {
      final code = await _versionCode().timeout(zeitlimit);
      if (code == null || code <= 0) return null;
      _letztePruefung = jetzt;
      final antwort = await _client
          .get(adresse, headers: const {'Cache-Control': 'no-cache'})
          .timeout(zeitlimit);
      if (antwort.statusCode != 200) return null;
      if (antwort.bodyBytes.length > maxVersionsDateiBytes) return null;
      final neu = ApkVersion.ausJson(antwort.body);
      if (neu == null) return null;
      if (neu.build <= buildAusVersionCode(code)) return null;
      final spaeter = _spaeterBuild;
      if (spaeter != null && neu.build <= spaeter) return null;
      // 0 = Universal-APK, 2 = arm64 (Standard-APK). Für 32 Bit (1) und
      // x86_64 (4) nur mit eigenem Eintrag anbieten, sonst passt die APK
      // nicht zum Gerät.
      final abi = abiAusVersionCode(code);
      final apk = (abi == 0 || abi == 2) ? neu.apk : neu.apkNachAbi[abi];
      if (apk == null) return null;
      return UpdateAngebot(neu, apk);
    } catch (_) {
      return null;
    } finally {
      _laeuft = false;
    }
  }

  /// „Später“: diese Build-Nummer (und ältere) bis zum nächsten Start nicht
  /// mehr anbieten.
  void spaeter(int build) => _spaeterBuild = build;
}
