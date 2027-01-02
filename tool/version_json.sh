#!/usr/bin/env bash
# Erzeugt web/apk-version.json: die Datei, die die Android-App beim Start
# prüft (lib/update/update_pruefung.dart). Sie liegt auf der eigenen
# Web-Adresse (https://honey-badger-chess.vercel.app/apk-version.json);
# /version.json schreibt `flutter build web` selbst, darum ein eigener Name.
#
#   tool/version_json.sh            Version+Build aus pubspec.yaml, Prüfsumme
#                                   aus SHA256SUMS.txt des GitHub-Releases
#                                   v<version>.<build> (muss existieren)
#   tool/version_json.sh --entwurf  ohne Release (ohne sha256)
#   HINWEIS_DE="…" tool/version_json.sh   optionaler Zusatztext (nur Deutsch)
#
# Reihenfolge beim Veröffentlichen: Build-Nummer in pubspec.yaml hochzählen,
# APKs bauen, Release anlegen, DANN dieses Skript, dann Web-Deploy. Sonst
# sehen alte Apps eine neue Build-Nummer, bevor die APK bereitsteht.
set -euo pipefail
cd "$(dirname "$0")/.."

REPO=butasioan-sketch/honeybadger-chess-webrtc
ENTWURF=0
[ "${1:-}" = "--entwurf" ] && ENTWURF=1

ZEILE=$(grep -E '^version:' pubspec.yaml | head -1 | sed 's/^version:[[:space:]]*//')
NAME=${ZEILE%%+*}
BUILD=${ZEILE##*+}
if [ -z "$NAME" ] || ! [[ "$BUILD" =~ ^[1-9][0-9]*$ ]]; then
  echo "pubspec.yaml: Version '$ZEILE' nicht im Format name+build" >&2; exit 1
fi
if [ "$BUILD" -ge 1000 ]; then
  # split-per-abi: versionCode = ABI*1000 + Build, Build muss < 1000 sein.
  echo "Build-Nummer $BUILD >= 1000 passt nicht zu --split-per-abi" >&2; exit 1
fi
TAG="v$NAME.$BUILD"

SHA=""
if [ "$ENTWURF" = 0 ]; then
  SUMMEN=$(gh release download "$TAG" -R "$REPO" -p SHA256SUMS.txt -O - 2>/dev/null) || {
    echo "Release $TAG (mit SHA256SUMS.txt) nicht gefunden. Erst Release anlegen oder --entwurf." >&2
    exit 1
  }
  for DATEI in HoneyBadgerChess.apk HoneyBadgerChess-32bit.apk HoneyBadgerChess-x86_64.apk; do
    printf '%s\n' "$SUMMEN" | awk -v d="$DATEI" '$2==d{f=1} END{exit !f}' \
      || { echo "$DATEI fehlt in SHA256SUMS.txt von $TAG" >&2; exit 1; }
  done
  SHA=$(printf '%s\n' "$SUMMEN" | awk '$2=="HoneyBadgerChess.apk"{print $1}')
fi

NEU=$(mktemp web/.apk-version.XXXXXX)
trap 'rm -f "$NEU"' EXIT
NAME="$NAME" BUILD="$BUILD" SHA="$SHA" REPO="$REPO" TAG="$TAG" HINWEIS_DE="${HINWEIS_DE:-}" \
python3 - <<'PY' > "$NEU"
import json, os
# Feste Tag-Adresse statt /latest/: genau die Dateien, deren Prüfsumme
# oben gelesen wurde.
basis = f"https://github.com/{os.environ['REPO']}/releases/download/{os.environ['TAG']}"
d = {
    "version": os.environ["NAME"],
    "build": int(os.environ["BUILD"]),
    "apk": f"{basis}/HoneyBadgerChess.apk",
    # ABI-Kennziffern von Flutter --split-per-abi: 1 = armeabi-v7a, 4 = x86_64
    "apk_abi": {
        "1": f"{basis}/HoneyBadgerChess-32bit.apk",
        "4": f"{basis}/HoneyBadgerChess-x86_64.apk",
    },
}
if os.environ["SHA"]:
    d["sha256"] = os.environ["SHA"]
if os.environ["HINWEIS_DE"].strip():
    d["hinweis_de"] = os.environ["HINWEIS_DE"].strip()
print(json.dumps(d, ensure_ascii=False, indent=2))
PY
python3 -c 'import json,sys; json.load(open(sys.argv[1]))' "$NEU"
mv "$NEU" web/apk-version.json
trap - EXIT
echo "web/apk-version.json: $NAME Build $BUILD${SHA:+ sha256 $SHA}"
