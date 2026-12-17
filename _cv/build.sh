#!/usr/bin/env bash
# Render _cv/YCHEN-CV.html to files/YCHEN-CV.pdf with headless Chrome.
set -euo pipefail
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$PWD/files/YCHEN-CV.pdf" "file://$PWD/_cv/YCHEN-CV.html"
