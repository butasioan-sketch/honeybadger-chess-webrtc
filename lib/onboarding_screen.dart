// Flutter 3.50 markiert flutter/material als veraltet (Nachfolger: Paket
// material_ui). Umstieg erst als eigener PR, weil Plugins (flutter_webrtc,
// qr_flutter) noch flutter/material nutzen.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'onboarding_prefs.dart';
import 'ui/hbc_theme.dart';

class _OnboardingStep {
  final IconData icon;
  final String title;
  final String body;
  const _OnboardingStep({
    required this.icon,
    required this.title,
    required this.body,
  });
}

// Store-konform formuliert: keine Anonymitaets-Versprechen,
// keine "military-grade"-Marketingfloskeln - nur, was die App wirklich
// tut (seit 01.01.2027 mit privatem Raum fuer Nachrichten/Dateien), damit niemand die App
// mit falschen Erwartungen installiert.
const _steps = [
  _OnboardingStep(
    icon: Icons.sports_esports,
    title: 'Schach mit Biss',
    body:
        'Gegen den Dachs (den Computer) oder zu zweit an einem Gerät – '
        'flach von oben oder als Tischansicht.',
  ),
  _OnboardingStep(
    icon: Icons.shield_outlined,
    title: 'Direkt von Gerät zu Gerät',
    body:
        'Online-Partie und privater Raum laufen direkt zwischen zwei '
        'Geräten (WebRTC, Ende-zu-Ende verschlüsselt) – kein Server, kein '
        'Konto. Ihr tauscht einen Code aus und bestätigt einen kurzen '
        'Sicherheitscode. Dann gehen Züge, Nachrichten, Bilder, PDFs, '
        'Audio und Videos nur zwischen euch zweien hin und her.',
  ),
  _OnboardingStep(
    icon: Icons.key_outlined,
    title: 'Geheimbotschaft im Spiel',
    body:
        'Eine Nachricht lässt sich mit einem Passwort in eine ganz '
        'normale Schachpartie verwandeln - die Züge sind die Nachricht. '
        'Auch das ist kein Messenger: du musst die Zugfolge selbst '
        'weitergeben.',
  ),
];

/// Wird einmalig beim ersten Start gezeigt (siehe onboarding_prefs.dart).
/// Baut kein neues Design-System auf - nutzt dieselben Obsidian/Gold-
/// Tokens wie der Rest der App.
class OnboardingScreen extends StatefulWidget {
  final VoidCallback onDone;
  const OnboardingScreen({super.key, required this.onDone});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await markOnboardingSeen();
    widget.onDone();
  }

  void _next() {
    if (_page == _steps.length - 1) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _page == _steps.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _finish,
                child: const Text(
                  'Überspringen',
                  style: TextStyle(color: HbcColors.inkMuted),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _steps.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) {
                  final step = _steps[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _Bild(step: step, erstes: i == 0),
                        const SizedBox(height: 32),
                        Text(
                          step.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          step.body,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            color: HbcColors.inkMuted,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_steps.length, (i) {
                final active = i == _page;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? HbcColors.gold : HbcColors.hairline,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _next,
                  child: Text(isLast ? 'Los geht\'s' : 'Weiter'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bild eines Schritts: beim ersten die Logo-Münze, sonst ein Goldmedaillon
/// mit Symbol – dieselbe Bildsprache wie das Hauptmenü.
class _Bild extends StatelessWidget {
  final _OnboardingStep step;
  final bool erstes;

  const _Bild({required this.step, required this.erstes});

  @override
  Widget build(BuildContext context) {
    const schein = [
      BoxShadow(color: Color(0x55D4AF37), blurRadius: 48, spreadRadius: 4),
    ];
    if (erstes) {
      return Container(
        width: 190,
        height: 190,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: schein,
        ),
        child: Image.asset('assets/brand/muenze_400.webp', width: 190),
      );
    }
    return Container(
      width: 128,
      height: 128,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: schein,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF3D98B), Color(0xFFD4AF37), Color(0xFF8A6A1F)],
        ),
      ),
      child: Icon(step.icon, size: 60, color: const Color(0xFF14110D)),
    );
  }
}
