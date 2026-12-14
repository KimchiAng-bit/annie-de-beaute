#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist
cp index.html annies-de-beaute-logo.png dist/
# Optional media file supplied separately. Existing deployments work without it.
if [ -f beauty-media.js ]; then
  cp beauty-media.js dist/
  sed 's|</body>|<script defer src="beauty-media.js"></script></body>|' index.html > dist/index.html
fi
mkdir -p dist/assets/assata
cp assets/assata/*.jpg dist/assets/assata/
cp assets/apricity.mp3 dist/assets/
cp assets/assata/*.avif dist/assets/assata/
