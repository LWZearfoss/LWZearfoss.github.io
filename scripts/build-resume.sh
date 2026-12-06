#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CHROME_BIN="${CHROME_BIN:-$(command -v google-chrome || command -v chromium)}"

if [ -z "${CHROME_BIN:-}" ]; then
  echo "Error: google-chrome or chromium not found in PATH" >&2
  exit 1
fi

"$CHROME_BIN" \
  --headless \
  --disable-gpu \
  --no-sandbox \
  --no-pdf-header-footer \
  --print-to-pdf="$ROOT_DIR/resume.pdf" \
  "file://$ROOT_DIR/resume-src/resume.html"

echo "Built $ROOT_DIR/resume.pdf"
