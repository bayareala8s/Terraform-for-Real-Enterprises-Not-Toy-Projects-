#!/usr/bin/env bash
set -euo pipefail

MODULE_DIR="${1:-}"

if [[ -z "${MODULE_DIR}" ]]; then
  echo "Usage: $0 <module_dir>"
  echo "Example: $0 course/Module-01-Enterprise-IaC-Fundamentals"
  exit 2
fi

if [[ ! -d "${MODULE_DIR}" ]]; then
  echo "Module directory not found: ${MODULE_DIR}"
  exit 2
fi

if ! command -v pandoc >/dev/null 2>&1; then
  echo "pandoc is required to build PDFs. Install pandoc and re-run."
  exit 3
fi

PDF_ENGINE_ARGS=()
if command -v tectonic >/dev/null 2>&1; then
  PDF_ENGINE_ARGS=(--pdf-engine=tectonic)
else
  echo "Warning: tectonic not found. pandoc will use its default PDF engine."
  echo "If PDF generation fails, install tectonic or a LaTeX distribution."
fi

LABS_DIR="${MODULE_DIR}/labs"
OUT_DIR="${MODULE_DIR}/pdfs"

if [[ ! -d "${LABS_DIR}" ]]; then
  echo "No labs folder found at: ${LABS_DIR}"
  exit 0
fi

mkdir -p "${OUT_DIR}"

shopt -s nullglob
LAB_FILES=("${LABS_DIR}"/*.md)
shopt -u nullglob

if [[ ${#LAB_FILES[@]} -eq 0 ]]; then
  echo "No lab markdown files found in ${LABS_DIR}"
  exit 0
fi

for lab in "${LAB_FILES[@]}"; do
  base="$(basename "${lab}" .md)"
  out="${OUT_DIR}/${base}.pdf"
  echo "Building ${out}"
  pandoc "${lab}" \
    -o "${out}" \
    "${PDF_ENGINE_ARGS[@]}"
done

echo "Done: ${MODULE_DIR} -> ${OUT_DIR}"


