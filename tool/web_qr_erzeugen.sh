#!/usr/bin/env bash
# Erzeugt web/qr-app.svg lokal aus lib/teilen.dart (teilenQrSvg/webQrUrl).
# Kein fremder QR-Dienst. Ohne QR_SCHREIBEN prueft derselbe Test nur, ob
# die Datei im Repo noch zum Code passt (laeuft so auch in der CI).
set -euo pipefail
cd "$(dirname "$0")/.."
QR_SCHREIBEN=1 flutter test test/web_landing_test.dart
