#!/usr/bin/env bash
# Собирает LaTeX-документ и печатает только суть ошибок.
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TEX_FILE="${1:-paper/main.tex}"
if [[ "$TEX_FILE" != /* ]]; then
    TEX_FILE="$PROJECT_DIR/$TEX_FILE"
fi

if [[ ! -f "$TEX_FILE" ]]; then
    echo "ERROR: File $TEX_FILE not found."
    exit 1
fi

DIR="$(dirname -- "$TEX_FILE")"
BASE="$(basename -- "$TEX_FILE")"
LOG_FILE="/tmp/opencode/tex_build.log"
mkdir -p -- "$(dirname -- "$LOG_FILE")"

set +e
(cd "$DIR" && latexmk -pdf -interaction=nonstopmode -halt-on-error "$BASE" >"$LOG_FILE" 2>&1)
STATUS=$?
set -e

if [[ "$STATUS" -ne 0 ]]; then
    echo "BUILD FAILED ($TEX_FILE). Key errors:"
    grep -E "^!|l\.[0-9]+|Undefined control sequence|Multiply-defined" "$LOG_FILE" | head -n 25 || true
    exit "$STATUS"
fi

echo "BUILD OK: $TEX_FILE"
