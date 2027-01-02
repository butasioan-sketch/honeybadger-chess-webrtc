// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'l10n/l10n.dart';
import 'l10n/sprache.dart';
import 'ui/hbc_theme.dart';

/// Öffnet die Sprachwahl von unten (Kachel „Sprache“ auf der Startseite).
Future<void> showSprachwahlSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: HbcColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => const SprachwahlSheet(),
  );
}

/// Durchsuchbare Liste aller Sprachen der App, jede im eigenen Namen
/// (Deutsch, English, Français, العربية …), oben „Gerätesprache“.
/// Die Liste kommt aus [AppLocalizations.supportedLocales]: jede neue
/// ARB-Datei erscheint hier automatisch.
class SprachwahlSheet extends StatefulWidget {
  const SprachwahlSheet({super.key});

  @override
  State<SprachwahlSheet> createState() => _SprachwahlSheetState();
}

class _SprachwahlSheetState extends State<SprachwahlSheet> {
  final _suche = TextEditingController();

  @override
  void dispose() {
    _suche.dispose();
    super.dispose();
  }

  /// Reihenfolge wie in [sprachNamen], unbekannte Codes ans Ende.
  static List<Locale> _sortiert() {
    final reihenfolge = sprachNamen.keys.toList();
    int rang(Locale l) {
      final i = reihenfolge.indexOf(l.languageCode);
      return i < 0 ? reihenfolge.length : i;
    }

    return [...AppLocalizations.supportedLocales]
      ..sort((a, b) => rang(a).compareTo(rang(b)));
  }

  bool _passt(Locale l, String q) {
    if (q.isEmpty) return true;
    final namen = sprachNamen[l.languageCode];
    return [
      l.toLanguageTag(),
      if (namen != null) namen.$1,
      if (namen != null) namen.$2,
    ].any((t) => t.toLowerCase().contains(q));
  }

  Future<void> _waehle(Locale? l) async {
    Navigator.of(context).pop();
    await setzeSprache(l);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final q = _suche.text.trim().toLowerCase();
    final gewaehlt = hbcSprache.value;
    final sprachen = _sortiert().where((l) => _passt(l, q)).toList();
    final zeigeGeraet = q.isEmpty || t.languageDevice.toLowerCase().contains(q);
    final hoehe = MediaQuery.of(context).size.height * 0.75;

    Widget eintrag({
      required Key key,
      required String titel,
      String? untertitel,
      required bool aktiv,
      required VoidCallback onTap,
    }) => ListTile(
      key: key,
      title: Text(titel),
      subtitle: untertitel == null ? null : Text(untertitel),
      trailing: aktiv ? Icon(Icons.check, color: HbcColors.gold) : null,
      selected: aktiv,
      onTap: onTap,
    );

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SizedBox(
          height: hoehe,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Text(
                  t.languageTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  key: const Key('sprache-suche'),
                  controller: _suche,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: t.languageSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    isDense: true,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  children: [
                    if (zeigeGeraet)
                      eintrag(
                        key: const Key('sprache-geraet'),
                        titel: t.languageDevice,
                        aktiv: gewaehlt == null,
                        onTap: () => _waehle(null),
                      ),
                    for (final l in sprachen)
                      eintrag(
                        key: Key('sprache-${l.toLanguageTag()}'),
                        titel: eigenname(l),
                        untertitel: sprachNamen[l.languageCode]?.$2,
                        aktiv: gewaehlt == l,
                        onTap: () => _waehle(l),
                      ),
                    if (sprachen.isEmpty && !zeigeGeraet)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          t.languageNoMatch,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: HbcColors.inkMuted),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
