#!/usr/bin/env bash
# Uso: scripts/render_cv.sh archivo.html "CV Nombre Apellido - Cargo.pdf"
# Genera el PDF con Chrome headless y avisa si no quedó en una página.
set -euo pipefail
HTML="$1"; PDF="$2"
CHROME="$(command -v google-chrome || command -v chromium || command -v chromium-browser || true)"
if [ -z "$CHROME" ]; then echo "No encontré Chrome/Chromium instalado." >&2; exit 1; fi
"$CHROME" --headless --no-sandbox --disable-gpu --no-pdf-header-footer --print-to-pdf="$PDF" "$HTML" >/dev/null 2>&1
if command -v pdfinfo >/dev/null; then
  PAGES=$(pdfinfo "$PDF" | awk '/^Pages:/{print $2}')
  echo "PDF generado: $PDF ($PAGES página(s))"
  if [ "$PAGES" != "1" ]; then echo "ATENCIÓN: el CV pasó de una página. Recorta texto (no achiques la letra)." >&2; exit 2; fi
else
  echo "PDF generado: $PDF (instala poppler-utils para verificar el número de páginas)"
fi
