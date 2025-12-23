#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
COURSE_DIR="${ROOT_DIR}/course"

if [[ ! -d "${COURSE_DIR}" ]]; then
  echo "course directory not found: ${COURSE_DIR}"
  exit 2
fi

found=0
for module in "${COURSE_DIR}"/Module-*; do
  if [[ -d "${module}" ]]; then
    found=1
    "${ROOT_DIR}/scripts/build_module_pdfs.sh" "${module}"
  fi
done

if [[ "${found}" -eq 0 ]]; then
  echo "No module folders found under ${COURSE_DIR}"
fi


