// Hinweis „Neue Version verfügbar“ (nur Android-APK, siehe
// update_pruefung.dart). Prüft beim Start und wenn die App wieder in den
// Vordergrund kommt (höchstens alle 6 h). Der Hinweis liegt als Ebene über
// der App statt als Navigator-Route, weil er im MaterialApp-`builder` sitzt
// (oberhalb des Navigators).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import 'update_pruefung.dart';

/// Prüfer für die ganze App. Null = keine Prüfung (Web, Desktop, Tests:
/// test/flutter_test_config.dart setzt ihn auf null).
UpdatePruefer? hbcUpdatePruefer =
    (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
    ? UpdatePruefer()
    : null;

/// Öffnet die APK-Adresse im externen Browser; false = ging nicht.
typedef AdresseOeffnen = Future<bool> Function(Uri adresse);

Future<bool> _imBrowserOeffnen(Uri adresse) async {
  try {
    return await launchUrl(adresse, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
}

class UpdateWaechter extends StatefulWidget {
  final Widget child;

  /// Standard: [hbcUpdatePruefer].
  final UpdatePruefer? pruefer;
  final AdresseOeffnen oeffne;

  const UpdateWaechter({
    super.key,
    required this.child,
    this.pruefer,
    this.oeffne = _imBrowserOeffnen,
  });

  @override
  State<UpdateWaechter> createState() => _UpdateWaechterState();
}

class _UpdateWaechterState extends State<UpdateWaechter>
    with WidgetsBindingObserver {
  UpdateAngebot? _angebot;

  UpdatePruefer? get _pruefer => widget.pruefer ?? hbcUpdatePruefer;

  @override
  void initState() {
    super.initState();
    if (_pruefer == null) return;
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pruefen();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _pruefen();
  }

  Future<void> _pruefen() async {
    final pruefer = _pruefer;
    if (!mounted || pruefer == null || _angebot != null) return;
    final angebot = await pruefer.pruefe();
    if (angebot == null || !mounted || _angebot != null) return;
    setState(() => _angebot = angebot);
  }

  void _spaeter() {
    final a = _angebot;
    if (a == null) return;
    _pruefer?.spaeter(a.neu.build);
    setState(() => _angebot = null);
  }

  Future<void> _jetzt() async {
    final a = _angebot;
    if (a == null) return;
    final ok = await widget.oeffne(a.apk);
    // Ging der Browser nicht auf, bleibt der Hinweis stehen.
    if (ok && mounted) setState(() => _angebot = null);
  }

  @override
  Widget build(BuildContext context) {
    // Immer derselbe Stack, damit das Kind (der Navigator) beim Ein- und
    // Ausblenden des Hinweises nicht neu aufgebaut wird.
    final a = _angebot;
    return Stack(
      fit: StackFit.passthrough,
      children: [widget.child, if (a != null) _hinweis(context, a)],
    );
  }

  Widget _hinweis(BuildContext context, UpdateAngebot a) {
    final l = context.l10n;
    final sprache = Localizations.localeOf(context).languageCode;
    final hinweis = a.neu.hinweise[sprache];
    // Tippen daneben = „Später“; nichts bleibt gesperrt.
    return Positioned.fill(
      child: Stack(
        children: [
          Positioned.fill(
            child: ModalBarrier(
              dismissible: true,
              onDismiss: _spaeter,
              color: Colors.black54,
            ),
          ),
          Center(
            child: AlertDialog(
              scrollable: true,
              title: Text(l.updateTitel(a.neu.version)),
              content: Text(
                hinweis == null ? l.updateText : '${l.updateText}\n\n$hinweis',
              ),
              actions: [
                TextButton(onPressed: _spaeter, child: Text(l.updateSpaeter)),
                FilledButton(onPressed: _jetzt, child: Text(l.updateJetzt)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
