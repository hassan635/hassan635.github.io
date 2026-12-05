#!/bin/bash
# Re-render the downloadable resume (assets/Hasan-Ali-Tariq-Resume.pdf) from index.html's print styles.
# Run after any edit to index.html, then commit both files.
set -e
cd "$(dirname "$0")"
CH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
TMP=".print-render.html"
sed 's/<details class="earlier">/<details class="earlier" open>/' index.html > "$TMP"
"$CH" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 \
  --print-to-pdf="assets/Hasan-Ali-Tariq-Resume.pdf" "file://$PWD/$TMP" 2>/dev/null
rm -f "$TMP"
ls -la assets/Hasan-Ali-Tariq-Resume.pdf
