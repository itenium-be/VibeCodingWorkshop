#!/usr/bin/env bash
# Lovable's *.asset.json imports point at /__l5e/assets-v1/..., which only Lovable hosting serves.
# Copy them from the project's preview host into the Worker's static assets.
set -euo pipefail
output="$1" lovable_host="$2"

grep -rhoE '/__l5e/assets-v1/[^/"`]+/[^/"`?\\]+' "$output" | sort -u | while read -r path; do
  curl -fsSL --create-dirs -o "$output/public$path" "https://$lovable_host$path"
done
