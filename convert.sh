#!/bin/bash
set -euo pipefail

WORKDIR="/proposal"
LATEX_DIR="${WORKDIR}/latex"
IMAGES_DIR="${WORKDIR}/images"
PREVIEW_DIR="${WORKDIR}/preview"
BUILD_PDF="${WORKDIR}/proposal.pdf"
OUTPUT_PDF="${WORKDIR}/proposal_for_emoji_salami.pdf"

echo "=== Generating images from SVG ==="
rsvg-convert -f pdf -o "${IMAGES_DIR}/salami_color.pdf" "${IMAGES_DIR}/salami_color.svg"
rsvg-convert -w 72 -h 72 "${IMAGES_DIR}/salami_color.svg" -o "${IMAGES_DIR}/salami_72x72_color.png"
rsvg-convert -w 18 -h 18 "${IMAGES_DIR}/salami_color.svg" -o "${IMAGES_DIR}/salami_18x18_color.png"
rsvg-convert -w 72 -h 72 "${IMAGES_DIR}/salami_bw.svg" -o "${IMAGES_DIR}/salami_72x72_bw.png"
rsvg-convert -w 18 -h 18 "${IMAGES_DIR}/salami_bw.svg" -o "${IMAGES_DIR}/salami_18x18_bw.png"
echo "=== Images generated ==="

echo "=== Compiling LaTeX document ==="

cd "${LATEX_DIR}"
lualatex -interaction=nonstopmode -output-directory="${WORKDIR}" proposal.tex || true
# Run twice for TOC / references
lualatex -interaction=nonstopmode -output-directory="${WORKDIR}" proposal.tex || true

# Verify PDF was created
if [ ! -f "${BUILD_PDF}" ]; then
    echo "ERROR: PDF was not generated"
    exit 1
fi

mv "${BUILD_PDF}" "${OUTPUT_PDF}"

# Clean up LaTeX build artifacts
rm -f "${WORKDIR}/proposal.aux" "${WORKDIR}/proposal.log" "${WORKDIR}/proposal.out"

echo "=== PDF compiled: ${OUTPUT_PDF} ==="

echo "=== Generating preview PNG ==="

mkdir -p "${PREVIEW_DIR}"

# Allow ImageMagick to read PDFs (override security policy)
if [ -f /etc/ImageMagick-7/policy.xml ]; then
    sed -i 's/<policy domain="coder" rights="none" pattern="PDF" \/>/<policy domain="coder" rights="read|write" pattern="PDF" \/>/g' /etc/ImageMagick-7/policy.xml 2>/dev/null || true
elif [ -f /etc/ImageMagick-6/policy.xml ]; then
    sed -i 's/<policy domain="coder" rights="none" pattern="PDF" \/>/<policy domain="coder" rights="read|write" pattern="PDF" \/>/g' /etc/ImageMagick-6/policy.xml 2>/dev/null || true
fi

convert -density 150 "${OUTPUT_PDF}[0]" -background white -alpha remove -alpha off -quality 90 "${PREVIEW_DIR}/preview.png"

echo "=== Preview generated: ${PREVIEW_DIR}/preview.png ==="
echo "=== Done ==="
