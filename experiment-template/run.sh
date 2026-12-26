#!/usr/bin/env bash
# __TOPIC__: единая точка запуска эксперимента.
# Использование: bash run.sh [configs/default.toml]
set -euo pipefail

TOPIC="__TOPIC__"
SLUG="__SLUG__"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${1:-$ROOT/configs/default.toml}"
PYTHON="${PYTHON:-python3}"

cd "$ROOT"

if [ ! -f "$CONFIG" ]; then
    echo "[$TOPIC] config not found: $CONFIG" >&2
    exit 2
fi

# 1. Интерпретатор
"$PYTHON" - <<'PY'
import sys
if sys.version_info < (3, 11):
    raise SystemExit("Python >= 3.11 required, got %s" % sys.version.split()[0])
PY

# 2. Входные данные
if [ ! -d "$ROOT/data/raw" ]; then
    echo "[$TOPIC] data/raw is missing; see data/README.md" >&2
    exit 2
fi

# 3. Каталог прогона
RUN_ID="$(date -u +%Y%m%d-%H%M%S)"
OUT="$ROOT/results/runs/$RUN_ID"
mkdir -p "$OUT/tables" "$OUT/figures" "$OUT/logs"

# 4. Прогон
echo "[$TOPIC] run $RUN_ID"
set +e
"$PYTHON" "$ROOT/src/$SLUG.py" --config "$CONFIG" --out "$OUT" \
    >"$OUT/logs/stdout.log" 2>"$OUT/logs/stderr.log"
STATUS=$?
set -e

cat "$OUT/logs/stdout.log"
if [ -s "$OUT/logs/stderr.log" ]; then
    cat "$OUT/logs/stderr.log" >&2
fi

# 5. Проверка артефактов
if [ "$STATUS" -ne 0 ]; then
    echo "[$TOPIC] FAILED (exit $STATUS). Logs: $OUT/logs/" >&2
    exit "$STATUS"
fi
if [ ! -f "$OUT/manifest.json" ]; then
    echo "[$TOPIC] manifest.json is missing" >&2
    exit 3
fi

# 6. Ссылка на последний прогон
ln -sfn "runs/$RUN_ID" "$ROOT/results/latest"

echo "[$TOPIC] OK"
echo "  run:      $OUT"
echo "  manifest: $OUT/manifest.json"
echo "  report:   make -C reports report"
