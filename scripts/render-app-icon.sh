#!/usr/bin/env bash
# Renders design/app-icon.svg into the PNG sizes of App/Assets.xcassets/AppIcon.appiconset.
# Run it after editing the SVG. Needs rsvg-convert (brew install librsvg).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOURCE="${ROOT}/design/app-icon.svg"
OUT="${ROOT}/App/Assets.xcassets/AppIcon.appiconset"

for size in 16 32 128 256 512; do
  rsvg-convert -w "${size}" -h "${size}" "${SOURCE}" -o "${OUT}/icon_${size}x${size}.png"
  rsvg-convert -w "$((size * 2))" -h "$((size * 2))" "${SOURCE}" -o "${OUT}/icon_${size}x${size}@2x.png"
done
