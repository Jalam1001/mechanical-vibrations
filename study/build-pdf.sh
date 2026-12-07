#!/usr/bin/env bash
# Regenerate study/teacher-as-course-designer.pdf from the study HTML.
# The study HTML (study/teacher-as-course-designer.html) is the source of truth;
# run this script after editing it so the PDF matches the same revision.
# Uses headless Chrome/Chromium. Site navigation, the skip link, the download
# button and the page footer are hidden in print via @media print in the HTML.
set -euo pipefail
cd "$(dirname "$0")"

CHROME=""
for c in google-chrome google-chrome-stable chromium chromium-browser; do
  if command -v "$c" >/dev/null 2>&1; then CHROME="$c"; break; fi
done
if [ -z "$CHROME" ]; then
  echo "No Chrome/Chromium found." >&2
  exit 1
fi

"$CHROME" --headless --disable-gpu --no-sandbox --no-pdf-header-footer \
  --print-to-pdf="teacher-as-course-designer.pdf" \
  "file://$PWD/teacher-as-course-designer.html" 2>/dev/null

echo "Wrote $PWD/teacher-as-course-designer.pdf"
