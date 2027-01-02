#!/usr/bin/env bash
# Nach `flutter build web`: legt alle Ersatzschriften, die die Flutter-Engine
# bei Bedarf nachlädt, unter build/web/schriften/ ab (eigene Adresse statt
# fonts.gstatic.com). Einmal geladene Dateien liegen im Cache
# ~/.cache/hbc-schriften und werden nicht erneut geholt.
# Aufruf: tool/schriften_holen.sh   (im Projektordner)
set -euo pipefail
js=build/web/main.dart.js
[ -f "$js" ] || { echo "FEHLER: erst flutter build web"; exit 1; }
grep -q 'fontFallbackBaseUrl: "schriften/"' build/web/flutter_bootstrap.js \
  || { echo "FEHLER: flutter_bootstrap.js ohne eigene Schriftadresse"; exit 1; }
cache="${HOME}/.cache/hbc-schriften"
ziel=build/web/schriften
mkdir -p "$cache" "$ziel"
liste=$(grep -oE "[\"'][a-z0-9]+/v[0-9]+/[^\"']{1,120}\.(woff2|ttf|otf)[\"']" "$js" | tr -d "\"'" | sort -u)
anzahl=$(printf '%s\n' "$liste" | grep -c .)
fehlt=0
while IFS= read -r f; do
  [ -n "$f" ] || continue
  if [ ! -s "$cache/$f" ]; then
    mkdir -p "$cache/$(dirname "$f")"
    curl -sf -o "$cache/$f.teil" "https://fonts.gstatic.com/s/$f" \
      && mv "$cache/$f.teil" "$cache/$f" || { echo "FEHLT: $f"; fehlt=$((fehlt+1)); continue; }
  fi
  mkdir -p "$ziel/$(dirname "$f")"
  cp "$cache/$f" "$ziel/$f"
done <<< "$liste"
echo "Schriften: $anzahl erwartet, $(find "$ziel" -type f | wc -l) in $ziel, fehlend: $fehlt"
[ "$fehlt" -eq 0 ]
