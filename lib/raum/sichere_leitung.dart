import 'dart:async';
import 'dart:convert';

import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../crypto_service.dart';

/// Was die Leitung zum Senden braucht – austauschbar für Tests.
abstract class RohKanal {
  void sende(String text);
  Future<int> gepuffert();
  set beiNachricht(void Function(String text) f);
}

/// WebRTC-Datenkanal als [RohKanal].
class WebRtcKanal implements RohKanal {
  final RTCDataChannel kanal;
  WebRtcKanal(this.kanal);

  @override
  void sende(String text) => kanal.send(RTCDataChannelMessage(text));

  @override
  Future<int> gepuffert() async {
    try {
      return await kanal.getBufferedAmount();
    } catch (_) {
      return kanal.bufferedAmount ?? 0;
    }
  }

  @override
  set beiNachricht(void Function(String text) f) {
    kanal.onMessage = (m) => f(m.text);
  }
}

/// Verschlüsselte Leitung zwischen zwei Geräten.
///
/// Warum es das braucht: [CryptoService] bindet jede Nachricht an eine
/// fortlaufende Nummer (Schutz gegen Wiederholen und Vertauschen). Ver- und
/// Entschlüsseln sind aber asynchron – kommen zwei Nachrichten gleichzeitig
/// an oder werden zwei gleichzeitig gesendet, würden beide dieselbe Nummer
/// benutzen und die zweite wäre verloren. Bei einzelnen Zügen fiel das nie
/// auf, bei Dateien (viele Teile hintereinander) ständig. Deshalb laufen
/// Senden und Empfangen hier je in einer festen Warteschlange.
///
/// Dazu bremst [sende], wenn der Sendepuffer voll ist, damit große Dateien
/// den Kanal nicht überlaufen lassen.
class SichereLeitung {
  final RohKanal kanal;
  final CryptoService crypto;

  /// Ab so viel ungesendeten Bytes wartet [sende].
  static const int pufferGrenze = 1 << 20; // 1 MiB

  final _nachrichten = StreamController<Map<String, dynamic>>.broadcast();
  Future<void> _sendeKette = Future.value();
  Future<void> _empfangsKette = Future.value();
  bool _geschlossen = false;

  SichereLeitung(this.kanal, this.crypto) {
    kanal.beiNachricht = _empfange;
  }

  factory SichereLeitung.webrtc(RTCDataChannel k, CryptoService c) =>
      SichereLeitung(WebRtcKanal(k), c);

  /// Alle entschlüsselten Nachrichten (JSON-Objekte) in Eingangsreihenfolge.
  Stream<Map<String, dynamic>> get nachrichten => _nachrichten.stream;

  void _empfange(String geheim) {
    _empfangsKette = _empfangsKette.then((_) async {
      if (_geschlossen) return;
      try {
        final klar = await crypto.decrypt(geheim);
        final daten = jsonDecode(klar);
        if (daten is Map) {
          _nachrichten.add(Map<String, dynamic>.from(daten));
        }
      } catch (_) {
        // Nicht entschlüsselbar oder kaputt: verwerfen. Die Nummernkette
        // rückt dann nicht vor (siehe CryptoService.decrypt).
      }
    });
  }

  /// Verschlüsselt und sendet [nachricht] – garantiert in Aufrufreihenfolge.
  Future<void> sende(Map<String, dynamic> nachricht) {
    final auftrag = _sendeKette.then((_) async {
      if (_geschlossen) throw StateError('Leitung geschlossen');
      final geheim = await crypto.encrypt(jsonEncode(nachricht));
      while (await kanal.gepuffert() > pufferGrenze) {
        if (_geschlossen) throw StateError('Leitung geschlossen');
        await Future<void>.delayed(const Duration(milliseconds: 15));
      }
      kanal.sende(geheim);
    });
    // Ein Fehler hält die Kette nicht an; der Aufrufer sieht ihn trotzdem.
    _sendeKette = auftrag.catchError((Object _) {});
    return auftrag;
  }

  void schliessen() {
    _geschlossen = true;
    _nachrichten.close();
  }
}
