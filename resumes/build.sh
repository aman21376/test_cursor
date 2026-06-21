#!/usr/bin/env bash
# Render the HTML resumes to A4 PDFs using headless Chrome.
set -euo pipefail
cd "$(dirname "$0")"

CHROME="$(command -v google-chrome || command -v chromium || command -v chromium-browser)"

render() {
  local html="$1" pdf="$2"
  local profile
  profile="$(mktemp -d)"
  # Chrome may not exit cleanly in headless container envs; the PDF is still
  # written, so we cap it with `timeout` and ignore the timeout exit code.
  timeout 60 "$CHROME" --headless=new --disable-gpu --no-sandbox \
    --user-data-dir="$profile" \
    --no-pdf-header-footer \
    --print-to-pdf="$pdf" "file://$PWD/$html" >/dev/null 2>&1 || true
  rm -rf "$profile"
  echo "Generated $pdf"
}

render "aman_ranjan_product_manager.html" "Aman_Ranjan_Product_Manager.pdf"
render "aman_ranjan_business.html"        "Aman_Ranjan_Business_Category_Client.pdf"
