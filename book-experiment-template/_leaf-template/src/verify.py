#!/usr/bin/env python3
"""Пример __EXAMPLE__ (книга __BOOK_KEY__): обёртка над examples/.

Запускает готовый скрипт проверки примера и раскладывает артефакты по
листу эксперимента:

* ``results/console.log`` — полный вывод;
* ``results/values.csv`` — разобранные строки ``[OK]``/``[FAIL]``;
* ``results/figures/`` — графики примера.

Скрипт примера не переписывается: он остаётся регрессией в ``examples/``.
"""

from __future__ import annotations

import csv
import os
import re
import subprocess
import sys
from pathlib import Path

BOOK = "__BOOK_KEY__"
EXAMPLE = "__EXAMPLE__"
SLUG = "__SLUG__"

# Имя скрипта в examples/: example_<номер с подчёркиваниями>_<slug>.py,
# например example_4_8_cusum_sn_markov.py.
EXAMPLE_SCRIPT = f"example_{EXAMPLE.replace('.', '_')}_{SLUG}.py"

ROOT = Path(__file__).resolve().parents[1]
REPO = ROOT.parents[2]
EXAMPLES = REPO / "examples"
RESULTS = ROOT / "results"

CHECK_RE = re.compile(
    r"\[(?P<mark>OK|FAIL)\s*\]\s*(?P<label>.*?):\s*получено=(?P<got>.*?)\s+книга=(?P<book>.*)$"
)


def parse_checks(text: str) -> list[dict[str, str]]:
    rows: list[dict[str, str]] = []
    for line in text.splitlines():
        match = CHECK_RE.search(line)
        if match:
            rows.append(
                {
                    "book": BOOK,
                    "example": EXAMPLE,
                    "check": match.group("label").strip(),
                    "book_value": match.group("book").strip(),
                    "got": match.group("got").strip(),
                    "result": match.group("mark").strip(),
                }
            )
    return rows


def write_values(rows: list[dict[str, str]]) -> None:
    path = RESULTS / "values.csv"
    with path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.DictWriter(
            fh,
            fieldnames=["book", "example", "check", "book_value", "got", "result"],
            lineterminator="\n",
        )
        writer.writeheader()
        writer.writerows(rows)


def main() -> int:
    script = EXAMPLES / EXAMPLE_SCRIPT
    if not script.is_file():
        raise SystemExit(f"example script not found: {script}")

    RESULTS.mkdir(parents=True, exist_ok=True)
    (RESULTS / "figures").mkdir(exist_ok=True)

    env = dict(os.environ)
    env["NPC_EXAMPLES_RESULTS"] = str(RESULTS / "figures")
    env["PYTHONPATH"] = os.pathsep.join(
        p for p in (str(EXAMPLES), str(REPO / "src"), env.get("PYTHONPATH", "")) if p
    )

    proc = subprocess.run(
        [sys.executable, str(script)],
        cwd=str(EXAMPLES),
        env=env,
        capture_output=True,
        text=True,
    )
    output = proc.stdout + proc.stderr
    print(output, end="")

    (RESULTS / "console.log").write_text(output, encoding="utf-8")
    rows = parse_checks(output)
    write_values(rows)
    print(
        f"\n[verify] checks: {len(rows)}, failed: "
        f"{sum(1 for row in rows if row['result'] == 'FAIL')}"
    )

    return proc.returncode


if __name__ == "__main__":
    raise SystemExit(main())
