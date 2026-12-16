#!/bin/bash
# Baut die beiden Presse-ZIPs (EN und DE) neu und legt sie nach assets/press/.
# Laufen lassen, wenn sich ein Text unter tools/presskit/, ein Screenshot (PNG), ein Trailer
# oder das App-Symbol geändert hat; danach die Größenangabe am Download-Knopf der Presseseiten prüfen.
#
# Aufruf: tools/presskit.sh   (Arbeitsordner /tmp/website/presskit, außerhalb des Repos)
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
src="$repo/assets/press"
txt="$repo/tools/presskit"
work=/tmp/website/presskit

mkdir -p "$work"
for lang in en de; do
  name="thousand-steps-presskit-$lang"
  kind="$(printf '%s' "$lang" | tr 'a-z' 'A-Z')"
  dir="$work/$name"
  rm -rf "$dir" "$work/$name.zip"
  mkdir -p "$dir/screenshots"

  cp "$src/$lang"/thousand-steps-"$lang"-*.png "$dir/screenshots/"
  cp "$src/$lang/thousand-steps-trailer-$lang.mp4" "$dir/Thousand-Steps-Trailer-$kind.mp4"
  cp "$src/icon-1024.png" "$dir/thousand-steps-icon-1024.png"
  cp "$txt/$lang"/*.txt "$dir/"

  chmod 755 "$dir" "$dir/screenshots"
  chmod 644 "$dir"/*.* "$dir/screenshots"/*

  (cd "$work" && zip -X -r -q "$name.zip" "$name")
  cp "$work/$name.zip" "$src/$name.zip"
  unzip -l "$src/$name.zip"
done
ls -l "$src"/thousand-steps-presskit-*.zip
