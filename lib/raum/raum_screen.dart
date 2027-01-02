import 'dart:async';
import 'dart:typed_data';

import 'dart:ui' as ui;

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
// Flutter 3.50 markiert flutter/material als veraltet (siehe main.dart).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../ui/hbc_theme.dart';
import 'aufnahme.dart';
import 'raum_dienst.dart';
import 'speichern.dart';

const _gold = Color(0xFFD4AF37);
const _goldHell = Color(0xFFF3D98B);

/// MIME-Typ aus der Dateiendung (nur zur Anzeige; der Inhalt wird nie
/// automatisch ausgeführt oder geöffnet).
String mimeFuer(String name) {
  final e = name.contains('.') ? name.split('.').last.toLowerCase() : '';
  const t = {
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'png': 'image/png',
    'gif': 'image/gif',
    'webp': 'image/webp',
    'heic': 'image/heic',
    'pdf': 'application/pdf',
    'txt': 'text/plain',
    'md': 'text/markdown',
    'csv': 'text/csv',
    'doc': 'application/msword',
    'docx':
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'xls': 'application/vnd.ms-excel',
    'xlsx': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'ppt': 'application/vnd.ms-powerpoint',
    'pptx':
        'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'odt': 'application/vnd.oasis.opendocument.text',
    'zip': 'application/zip',
    'mp3': 'audio/mpeg',
    'm4a': 'audio/mp4',
    'aac': 'audio/aac',
    'ogg': 'audio/ogg',
    'opus': 'audio/opus',
    'weba': 'audio/webm',
    'wav': 'audio/wav',
    'webm': 'video/webm',
    'mp4': 'video/mp4',
    'mov': 'video/quicktime',
    'mkv': 'video/x-matroska',
  };
  return t[e] ?? 'application/octet-stream';
}

String groesseText(int b) {
  if (b < 1024) return '$b B';
  if (b < 1024 * 1024) return '${(b / 1024).toStringAsFixed(0)} KB';
  return '${(b / 1024 / 1024).toStringAsFixed(1)} MB';
}

IconData _symbol(RaumNachricht n) {
  final m = n.mime ?? '';
  if (m.startsWith('image/')) return Icons.image_outlined;
  if (m.startsWith('audio/')) return Icons.graphic_eq;
  if (m.startsWith('video/')) return Icons.movie_outlined;
  if (m == 'application/pdf') return Icons.picture_as_pdf_outlined;
  if (m.startsWith('text/')) return Icons.description_outlined;
  if (m.contains('zip')) return Icons.folder_zip_outlined;
  return Icons.insert_drive_file_outlined;
}

/// Der private Raum: Nachrichten und Dateien zwischen genau zwei Geräten.
class RaumScreen extends StatefulWidget {
  final RaumDienst raum;
  final String gegenueber;

  const RaumScreen({super.key, required this.raum, this.gegenueber = 'Freund'});

  @override
  State<RaumScreen> createState() => _RaumScreenState();
}

class _RaumScreenState extends State<RaumScreen> with WidgetsBindingObserver {
  final _eingabe = TextEditingController();
  final _liste = ScrollController();
  bool _waehltDatei = false;
  final _aufnahme = Sprachaufnahme();
  Timer? _uhr;
  bool _sendetAufnahme = false;

  RaumDienst get raum => widget.raum;

  @override
  void initState() {
    super.initState();
    raum.sichtbar = true;
    raum.addListener(_geaendert);
    WidgetsBinding.instance.addObserver(this);
    // Nicht während des Aufbaus benachrichtigen (der Spielbildschirm darunter
    // würde sonst mitten im Build neu zeichnen wollen).
    WidgetsBinding.instance.addPostFrameCallback((_) => raum.gelesen());
  }

  @override
  void dispose() {
    raum.removeListener(_geaendert);
    WidgetsBinding.instance.removeObserver(this);
    raum.sichtbar = false;
    _uhr?.cancel();
    unawaited(_aufnahme.dispose());
    _eingabe.dispose();
    _liste.dispose();
    super.dispose();
  }

  /// App im Hintergrund: Aufnahme sofort verwerfen, Mikrofon aus.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && _aufnahme.aktiv) {
      unawaited(_aufnahmeVerwerfen(hinweis: 'Aufnahme verworfen.'));
    }
  }

  void _geaendert() {
    if (!mounted) return;
    if (raum.getrennt && _aufnahme.aktiv) {
      unawaited(
        _aufnahmeVerwerfen(hinweis: 'Verbindung weg – Aufnahme verworfen.'),
      );
    }
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) => raum.gelesen());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_liste.hasClients) {
        _liste.animateTo(
          _liste.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _senden() async {
    final t = _eingabe.text;
    if (t.trim().isEmpty) return;
    _eingabe.clear();
    try {
      await raum.sendeText(t);
    } on ArgumentError catch (e) {
      _hinweis('${e.message}');
    }
  }

  void _hinweis(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _aufnahmeStarten() async {
    if (_aufnahme.aktiv || raum.getrennt) return;
    setState(() {});
    final ok = await _aufnahme.starten(beiGrenze: _aufnahmeSenden);
    if (!mounted) return;
    setState(() {});
    if (!ok) {
      if (raum.getrennt) return;
      _hinweis(
        'Kein Mikrofon: Bitte den Zugriff auf das Mikrofon erlauben '
        '(Browser: Schloss-Symbol neben der Adresse).',
      );
      return;
    }
    _uhr?.cancel();
    _uhr = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      // Von einer anderen Seite überdeckt (z. B. Bildansicht): verwerfen.
      if (ModalRoute.of(context)?.isCurrent == false) {
        unawaited(_aufnahmeVerwerfen(hinweis: 'Aufnahme verworfen.'));
        return;
      }
      setState(() {});
    });
  }

  Future<void> _aufnahmeSenden() async {
    if (_sendetAufnahme || !_aufnahme.laeuft) return;
    _sendetAufnahme = true;
    _uhr?.cancel();
    final Sprachnachricht? s;
    try {
      s = await _aufnahme.beenden();
    } finally {
      _sendetAufnahme = false;
    }
    if (!mounted) return;
    setState(() {});
    if (s == null) {
      _hinweis('Aufnahme zu kurz oder nicht lesbar – nichts gesendet.');
      return;
    }
    unawaited(
      raum
          .sendeDatei(s.name, s.mime, s.daten)
          .catchError(
            (Object e) => _hinweis(
              e is ArgumentError
                  ? '${e.message}'
                  : 'Sprachnachricht nicht gesendet.',
            ),
          ),
    );
  }

  Future<void> _aufnahmeVerwerfen({String? hinweis}) async {
    _uhr?.cancel();
    final warAktiv = _aufnahme.aktiv;
    await _aufnahme.verwerfen();
    if (!mounted) return;
    setState(() {});
    if (warAktiv && hinweis != null) _hinweis(hinweis);
  }

  Future<void> _dateiWaehlen() async {
    if (_waehltDatei) return;
    setState(() => _waehltDatei = true);
    try {
      final dateien = await FilePicker.pickFiles();
      for (final f in dateien) {
        final laenge = await f.length() ?? 0;
        if (laenge > RaumDienst.maxDateiGroesse) {
          _hinweis('${f.name}: größer als 100 MB – nicht gesendet.');
          continue;
        }
        final bytes = await f.readAsBytes();
        unawaited(
          raum
              .sendeDatei(f.name, mimeFuer(f.name), bytes)
              .catchError(
                (Object e) => _hinweis(
                  e is ArgumentError ? '${e.message}' : 'Datei nicht gesendet.',
                ),
              ),
        );
      }
    } catch (_) {
      _hinweis('Datei konnte nicht gelesen werden.');
    } finally {
      if (mounted) setState(() => _waehltDatei = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final liste = raum.nachrichten;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Privater Raum'),
            Text(
              'Ende-zu-Ende verschlüsselt · kein Server',
              style: TextStyle(fontSize: 12, color: HbcColors.inkMuted),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: liste.isEmpty
                ? const _LeererRaum()
                : ListView.builder(
                    controller: _liste,
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                    itemCount: liste.length,
                    itemBuilder: (context, i) => _Blase(
                      n: liste[i],
                      onSpeichern: () => _speichern(liste[i]),
                      onAbbrechen: () => raum.abbrechen(liste[i]),
                    ),
                  ),
          ),
          if (_aufnahme.aktiv)
            _AufnahmeLeiste(
              dauer: _aufnahme.dauer,
              onSenden: _aufnahmeSenden,
              onVerwerfen: _aufnahmeVerwerfen,
            )
          else
            _Eingabe(
              controller: _eingabe,
              onSenden: _senden,
              onDatei: _dateiWaehlen,
              onMikrofon: raum.getrennt ? null : _aufnahmeStarten,
              waehlt: _waehltDatei,
            ),
        ],
      ),
    );
  }

  Future<void> _speichern(RaumNachricht n) async {
    final d = n.daten;
    if (d == null) return;
    try {
      // Typ lokal aus dem bereinigten Namen, nie die Angabe der Gegenseite.
      await dateiSpeichern(n.dateiName!, mimeFuer(n.dateiName!), d);
    } catch (_) {
      _hinweis('Speichern nicht möglich.');
    }
  }
}

class _LeererRaum extends StatelessWidget {
  const _LeererRaum();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lock_outline, size: 56, color: _gold),
            SizedBox(height: 16),
            Text(
              'Nur ihr zwei',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 10),
            Text(
              'Nachrichten, Bilder, Sprachaufnahmen, PDFs und Videos gehen '
              'direkt von Gerät zu Gerät – verschlüsselt, ohne Server, ohne '
              'Konto. Nichts wird irgendwo gespeichert: Schließt ihr den '
              'Raum, ist der Verlauf weg.',
              textAlign: TextAlign.center,
              style: TextStyle(color: HbcColors.inkMuted, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}

class _Eingabe extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSenden;
  final VoidCallback onDatei;
  final VoidCallback? onMikrofon;
  final bool waehlt;

  const _Eingabe({
    required this.controller,
    required this.onSenden,
    required this.onDatei,
    required this.onMikrofon,
    required this.waehlt,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 8),
        decoration: BoxDecoration(
          color: HbcColors.surface,
          border: const Border(top: BorderSide(color: Color(0x33D4AF37))),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            IconButton(
              tooltip: 'Datei senden (Bild, PDF, Audio, Video …)',
              onPressed: waehlt ? null : onDatei,
              icon: waehlt
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.attach_file),
            ),
            Expanded(
              child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 5,
                maxLength: RaumDienst.maxTextLaenge,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSenden(),
                decoration: const InputDecoration(
                  hintText: 'Nachricht',
                  counterText: '',
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Sprachnachricht aufnehmen',
              onPressed: onMikrofon,
              icon: const Icon(Icons.mic_none),
            ),
            IconButton.filled(
              tooltip: 'Senden',
              style: IconButton.styleFrom(
                backgroundColor: _gold,
                foregroundColor: const Color(0xFF14110D),
              ),
              onPressed: onSenden,
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}

/// Leiste während der Aufnahme: roter Punkt, Zeit, Verwerfen, Senden.
class _AufnahmeLeiste extends StatelessWidget {
  final Duration dauer;
  final VoidCallback onSenden;
  final VoidCallback onVerwerfen;

  const _AufnahmeLeiste({
    required this.dauer,
    required this.onSenden,
    required this.onVerwerfen,
  });

  @override
  Widget build(BuildContext context) {
    final m = dauer.inMinutes;
    final s = (dauer.inSeconds % 60).toString().padLeft(2, '0');
    final rest = Sprachaufnahme.maxDauer - dauer;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 8),
        decoration: BoxDecoration(
          color: HbcColors.surface,
          border: const Border(top: BorderSide(color: Color(0x33D4AF37))),
        ),
        child: Row(
          children: [
            IconButton(
              tooltip: 'Aufnahme verwerfen',
              onPressed: onVerwerfen,
              icon: const Icon(Icons.delete_outline),
            ),
            const Icon(Icons.fiber_manual_record, color: Color(0xFFD9412E)),
            const SizedBox(width: 6),
            Semantics(
              liveRegion: true,
              label: 'Aufnahme läuft, $m Minuten $s Sekunden',
              excludeSemantics: true,
              child: Text(
                '$m:$s',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [ui.FontFeature.tabularFigures()],
                  color: HbcColors.ink,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                rest < const Duration(seconds: 30)
                    ? 'Noch ${rest.inSeconds} s'
                    : 'Aufnahme läuft …',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: HbcColors.inkMuted),
              ),
            ),
            IconButton.filled(
              tooltip: 'Sprachnachricht senden',
              style: IconButton.styleFrom(
                backgroundColor: _gold,
                foregroundColor: const Color(0xFF14110D),
              ),
              onPressed: onSenden,
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}

class _Blase extends StatelessWidget {
  final RaumNachricht n;
  final VoidCallback onSpeichern;
  final VoidCallback onAbbrechen;

  const _Blase({
    required this.n,
    required this.onSpeichern,
    required this.onAbbrechen,
  });

  @override
  Widget build(BuildContext context) {
    final mir = n.vonMir;
    final zeit =
        '${n.zeit.hour.toString().padLeft(2, '0')}:${n.zeit.minute.toString().padLeft(2, '0')}';
    final inhalt = n.istDatei
        ? 'Datei ${n.dateiName}, ${groesseText(n.groesse)}'
        : (n.text ?? '');
    final status =
        n.fehler ?? (mir ? (n.angekommen ? 'angekommen' : 'gesendet') : '');
    return Semantics(
      container: true,
      label:
          '${mir ? 'Du' : 'Freund'}, $zeit: $inhalt'
          '${status.isEmpty ? '' : ', $status'}',
      child: _blase(context, mir, zeit),
    );
  }

  Widget _blase(BuildContext context, bool mir, String zeit) {
    return Align(
      alignment: mir ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.fromLTRB(12, 9, 12, 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(mir ? 16 : 4),
              bottomRight: Radius.circular(mir ? 4 : 16),
            ),
            gradient: mir
                ? LinearGradient(
                    colors: HbcColors.istHell
                        ? const [Color(0xFFF7E7BE), Color(0xFFF0DBA6)]
                        : const [Color(0xFF3A2E14), Color(0xFF2A2210)],
                  )
                : null,
            color: mir
                ? null
                : (HbcColors.istHell ? Colors.white : const Color(0xFF1E1A14)),
            border: Border.all(
              color: mir
                  ? const Color(0x66D4AF37)
                  : (HbcColors.istHell
                        ? HbcColors.hairline
                        : const Color(0x22FFFFFF)),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (n.istDatei)
                _DateiInhalt(
                  n: n,
                  onSpeichern: onSpeichern,
                  onAbbrechen: onAbbrechen,
                )
              else
                Align(
                  alignment: Alignment.centerLeft,
                  child: SelectableText(
                    n.text ?? '',
                    style: const TextStyle(fontSize: 15.5, height: 1.35),
                  ),
                ),
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (n.fehler != null)
                    Text(
                      '${n.fehler} · ',
                      style: const TextStyle(
                        fontSize: 11,
                        color: HbcColors.danger,
                      ),
                    ),
                  Text(
                    zeit,
                    style: TextStyle(fontSize: 11, color: HbcColors.inkMuted),
                  ),
                  if (mir) ...[
                    const SizedBox(width: 4),
                    Icon(
                      n.angekommen ? Icons.done_all : Icons.done,
                      size: 14,
                      color: n.angekommen ? _goldHell : HbcColors.inkMuted,
                      semanticLabel: n.angekommen ? 'angekommen' : 'gesendet',
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateiInhalt extends StatelessWidget {
  final RaumNachricht n;
  final VoidCallback onSpeichern;
  final VoidCallback onAbbrechen;

  const _DateiInhalt({
    required this.n,
    required this.onSpeichern,
    required this.onAbbrechen,
  });

  @override
  Widget build(BuildContext context) {
    final d = n.daten;
    final laeuft = n.fehler == null && (n.vonMir ? !n.angekommen : d == null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (n.istBild && d != null)
          GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => _BildGross(daten: d, name: n.dateiName!),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 260),
                child: SicheresBild(daten: d, breite: 720),
              ),
            ),
          ),
        if (n.istAudio && d != null) _AudioSpieler(daten: d, mime: n.mime!),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_symbol(n), color: _gold, size: 28),
              const SizedBox(width: 10),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      n.dateiName!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      groesseText(n.groesse),
                      style: TextStyle(fontSize: 12, color: HbcColors.inkMuted),
                    ),
                  ],
                ),
              ),
              if (d != null && !n.vonMir)
                IconButton(
                  tooltip: 'Speichern',
                  onPressed: onSpeichern,
                  icon: const Icon(Icons.download_outlined, color: _goldHell),
                ),
              if (laeuft && n.vonMir)
                IconButton(
                  tooltip: 'Abbrechen',
                  onPressed: onAbbrechen,
                  icon: Icon(Icons.close, color: HbcColors.inkMuted),
                ),
            ],
          ),
        ),
        if (laeuft)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: SizedBox(
              width: 200,
              child: LinearProgressIndicator(
                value: n.fortschritt,
                color: _gold,
                backgroundColor: const Color(0x33D4AF37),
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
      ],
    );
  }
}

/// Spielt eine empfangene/gesendete Audiodatei direkt aus dem Speicher ab.
class _AudioSpieler extends StatefulWidget {
  final Uint8List daten;
  final String mime;
  const _AudioSpieler({required this.daten, required this.mime});

  @override
  State<_AudioSpieler> createState() => _AudioSpielerState();
}

class _AudioSpielerState extends State<_AudioSpieler> {
  final _p = AudioPlayer();
  bool _spielt = false;
  Duration _pos = Duration.zero;
  Duration _dauer = Duration.zero;
  final _abos = <StreamSubscription<Object?>>[];

  @override
  void initState() {
    super.initState();
    _abos
      ..add(
        _p.onPlayerStateChanged.listen((s) {
          if (mounted) setState(() => _spielt = s == PlayerState.playing);
        }),
      )
      ..add(
        _p.onPositionChanged.listen((d) {
          if (mounted) setState(() => _pos = d);
        }),
      )
      ..add(
        _p.onDurationChanged.listen((d) {
          if (mounted) setState(() => _dauer = d);
        }),
      );
  }

  @override
  void dispose() {
    for (final a in _abos) {
      a.cancel();
    }
    _p.dispose();
    super.dispose();
  }

  Future<void> _umschalten() async {
    try {
      if (_spielt) {
        await _p.pause();
      } else {
        await _p.play(BytesSource(widget.daten, mimeType: widget.mime));
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final max = _dauer.inMilliseconds.toDouble();
    return SizedBox(
      width: 240,
      child: Row(
        children: [
          IconButton(
            tooltip: _spielt ? 'Pause' : 'Abspielen',
            onPressed: _umschalten,
            icon: Icon(
              _spielt ? Icons.pause_circle : Icons.play_circle,
              color: _goldHell,
              size: 34,
            ),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: max <= 0 ? 0 : (_pos.inMilliseconds / max).clamp(0, 1),
              color: _gold,
              backgroundColor: const Color(0x33D4AF37),
              minHeight: 3,
            ),
          ),
        ],
      ),
    );
  }
}

class _BildGross extends StatelessWidget {
  final Uint8List daten;
  final String name;
  const _BildGross({required this.daten, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(name, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            tooltip: 'Speichern',
            onPressed: () => dateiSpeichern(name, mimeFuer(name), daten),
            icon: const Icon(Icons.download_outlined),
          ),
        ],
      ),
      body: InteractiveViewer(
        maxScale: 6,
        child: Center(child: SicheresBild(daten: daten, breite: 2048)),
      ),
    );
  }
}

/// Höchstens so viele Bildpunkte dekodiert die App überhaupt – ein
/// winziges, extrem komprimiertes Riesenbild könnte sonst den Speicher
/// sprengen („Dekompressionsbombe“).
const int maxBildpunkte = 40 * 1000 * 1000;

/// Liest nur den Kopf des Bildes (Breite/Höhe), ohne es zu dekodieren.
Future<(int, int)?> bildMasse(Uint8List daten) async {
  ui.ImmutableBuffer? puffer;
  ui.ImageDescriptor? d;
  try {
    puffer = await ui.ImmutableBuffer.fromUint8List(daten);
    d = await ui.ImageDescriptor.encoded(puffer);
    return (d.width, d.height);
  } catch (_) {
    return null;
  } finally {
    d?.dispose();
    puffer?.dispose();
  }
}

/// Zeigt ein fremdes Bild erst nach Größenprüfung und immer verkleinert
/// dekodiert ([breite] Pixel breit höchstens).
class SicheresBild extends StatefulWidget {
  final Uint8List daten;
  final int breite;
  const SicheresBild({super.key, required this.daten, required this.breite});

  @override
  State<SicheresBild> createState() => _SicheresBildState();
}

class _SicheresBildState extends State<SicheresBild> {
  late Future<(int, int)?> _masse = bildMasse(widget.daten);

  @override
  void didUpdateWidget(SicheresBild alt) {
    super.didUpdateWidget(alt);
    // Anderes Bild im selben Platz: Maße neu prüfen.
    if (!identical(alt.daten, widget.daten)) _masse = bildMasse(widget.daten);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(int, int)?>(
      future: _masse,
      builder: (context, s) {
        if (s.connectionState != ConnectionState.done) {
          return const SizedBox(
            width: 120,
            height: 80,
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        }
        final m = s.data;
        if (m == null ||
            m.$1 <= 0 ||
            m.$2 <= 0 ||
            m.$1 * m.$2 > maxBildpunkte) {
          return const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Keine Vorschau (Bild zu groß oder unbekanntes Format) – '
              'zum Ansehen speichern.',
            ),
          );
        }
        return Image.memory(
          widget.daten,
          fit: BoxFit.contain,
          gaplessPlayback: true,
          cacheWidth: m.$1 > widget.breite ? widget.breite : null,
          errorBuilder: (_, _, _) => const Padding(
            padding: EdgeInsets.all(12),
            child: Text('Bild kann hier nicht angezeigt werden'),
          ),
        );
      },
    );
  }
}
