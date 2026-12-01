#!/usr/bin/env bash
# Rebases root-absolute URLs the Vite base doesn't cover, and copies Lovable CDN assets
# (served only by Lovable hosting) into the static output.
set -euo pipefail
out="$1" base="$2" lovable_host="$3"

{ grep -rhoE '/__l5e/assets-v1/[^/"`]+/[^/"`?\\]+' "$out" || true; } | sort -u | while read -r path; do
  curl -fsSL --create-dirs -o "$out$path" "https://$lovable_host$path"
done

find "$out" -name '*.html' -o -name '*.js' | xargs sed -i \
  -e "s#\([\"\`]\)/__l5e/#\1$base/__l5e/#g" \
  -e "s#\([\"\`]\)/favicon\.#\1$base/favicon.#g"
