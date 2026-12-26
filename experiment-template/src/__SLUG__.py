#!/usr/bin/env python3
"""__TOPIC__: скелет эксперимента.

Читает CSV, считает описательные статистики и bootstrap-интервал,
пишет таблицы, SVG-график и manifest.json.

Зависимости — только стандартная библиотека Python >= 3.11.
Замените расчёт на реальный, сохранив контракт:
    --config <toml> --out <каталог прогона>
и запись manifest.json.
"""

from __future__ import annotations

import argparse
import csv
import hashlib
import importlib
import json
import platform
import random
import statistics
import sys
import time
from datetime import datetime, timezone
from html import escape
from pathlib import Path

try:
    import tomllib
except ModuleNotFoundError as exc:  # pragma: no cover
    raise SystemExit("Python >= 3.11 (tomllib) is required") from exc

EXPERIMENT = "__TOPIC__"
PACKAGES = ("numpy", "pandas", "scipy", "matplotlib")


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def load_config(path: Path) -> dict:
    with path.open("rb") as fh:
        return tomllib.load(fh)


def read_series(path: Path, column: str) -> tuple[list[str], list[float]]:
    with path.open(newline="", encoding="utf-8") as fh:
        reader = csv.DictReader(fh)
        if reader.fieldnames is None:
            raise SystemExit(f"empty CSV: {path}")
        if column not in reader.fieldnames:
            raise SystemExit(
                f"column {column!r} not found in {path}; "
                f"available: {', '.join(reader.fieldnames)}"
            )
        label_column = reader.fieldnames[0]
        labels: list[str] = []
        values: list[float] = []
        for line, row in enumerate(reader, start=2):
            try:
                values.append(float(row[column]))
            except (TypeError, ValueError) as exc:
                raise SystemExit(f"{path}:{line}: not a number in {column!r}") from exc
            labels.append(row[label_column])
    if not values:
        raise SystemExit(f"no rows in {path}")
    return labels, values


def bootstrap_ci(values: list[float], seed: int, repeats: int) -> tuple[float, float]:
    """Простой percentile bootstrap для среднего."""
    rng = random.Random(seed)
    n = len(values)
    means = sorted(
        statistics.fmean(values[rng.randrange(n)] for _ in range(n))
        for _ in range(max(repeats, 1))
    )
    low = means[int(0.025 * len(means))]
    high = means[min(len(means) - 1, int(0.975 * len(means)))]
    return low, high


def write_summary(path: Path, values: list[float], seed: int, repeats: int) -> dict:
    low, high = bootstrap_ci(values, seed, repeats)
    summary = {
        "n": len(values),
        "mean": statistics.fmean(values),
        "std": statistics.stdev(values) if len(values) > 1 else 0.0,
        "median": statistics.median(values),
        "min": min(values),
        "max": max(values),
        "ci_low": low,
        "ci_high": high,
    }
    with path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.writer(fh)
        writer.writerow(["metric", "value"])
        for key, value in summary.items():
            writer.writerow([key, value])
    return summary


def write_series(path: Path, labels: list[str], values: list[float]) -> None:
    with path.open("w", newline="", encoding="utf-8") as fh:
        writer = csv.writer(fh)
        writer.writerow(["t", "value"])
        writer.writerows(zip(labels, values))


def write_svg(path: Path, labels: list[str], values: list[float]) -> None:
    width, height, pad = 640, 360, 48
    low, high = min(values), max(values)
    span = high - low or 1.0
    step = (width - 2 * pad) / max(len(values) - 1, 1)

    def point(index: int, value: float) -> tuple[float, float]:
        x = pad + index * step
        y = height - pad - (value - low) / span * (height - 2 * pad)
        return x, y

    points = " ".join(
        f"{x:.1f},{y:.1f}" for x, y in (point(i, v) for i, v in enumerate(values))
    )
    first = point(0, values[0])
    last = point(len(values) - 1, values[-1])
    svg = f"""<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}">
  <rect width="100%" height="100%" fill="#ffffff"/>
  <line x1="{pad}" y1="{height - pad}" x2="{width - pad}" y2="{height - pad}" stroke="#808080"/>
  <line x1="{pad}" y1="{pad}" x2="{pad}" y2="{height - pad}" stroke="#808080"/>
  <polyline fill="none" stroke="#2E86AB" stroke-width="2" points="{points}"/>
  <circle cx="{first[0]:.1f}" cy="{first[1]:.1f}" r="3" fill="#2E86AB"/>
  <circle cx="{last[0]:.1f}" cy="{last[1]:.1f}" r="3" fill="#B22222"/>
  <text x="{pad}" y="{height - pad + 24}" font-family="sans-serif" font-size="12">t = {escape(labels[0])}</text>
  <text x="{width - pad}" y="{height - pad + 24}" text-anchor="end" font-family="sans-serif" font-size="12">t = {escape(labels[-1])}</text>
  <text x="{pad - 8}" y="{pad + 4}" text-anchor="end" font-family="sans-serif" font-size="12">{high:.3g}</text>
  <text x="{pad - 8}" y="{height - pad}" text-anchor="end" font-family="sans-serif" font-size="12">{low:.3g}</text>
  <text x="{width / 2:.0f}" y="24" text-anchor="middle" font-family="sans-serif" font-size="14">__TOPIC__</text>
</svg>
"""
    path.write_text(svg, encoding="utf-8")


def package_versions() -> dict[str, str]:
    versions: dict[str, str] = {}
    for name in PACKAGES:
        try:
            module = importlib.import_module(name)
        except Exception:
            continue
        versions[name] = str(getattr(module, "__version__", "unknown"))
    return versions


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="__TOPIC__: скелет эксперимента")
    parser.add_argument("--config", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args(argv)

    started = datetime.now(timezone.utc)
    clock = time.perf_counter()
    root = Path(__file__).resolve().parents[1]
    config = load_config(args.config)

    if args.dry_run:
        print(json.dumps(config, ensure_ascii=False, indent=2))
        return 0

    out = args.out.resolve()
    (out / "tables").mkdir(parents=True, exist_ok=True)
    (out / "figures").mkdir(parents=True, exist_ok=True)

    input_path = (root / config["data"]["input"]).resolve()
    if not input_path.is_file():
        raise SystemExit(f"input not found: {input_path}; see data/README.md")

    seed = int(config["seed"])
    repeats = int(config.get("run", {}).get("repeats", 1))
    labels, values = read_series(input_path, config["data"]["value_column"])

    summary_path = out / "tables" / "summary.csv"
    series_path = out / "tables" / "series.csv"
    figure_path = out / "figures" / "series.svg"

    summary = write_summary(summary_path, values, seed, repeats)
    write_series(series_path, labels, values)
    write_svg(figure_path, labels, values)

    outputs = [summary_path, series_path, figure_path]
    manifest = {
        "experiment": EXPERIMENT,
        "run_id": out.name,
        "command": " ".join([Path(sys.executable).name, *sys.argv]),
        "seed": seed,
        "python": platform.python_version(),
        "platform": platform.platform(),
        "packages": package_versions(),
        "config": config,
        "inputs": [
            {
                "path": str(input_path.relative_to(root))
                if input_path.is_relative_to(root)
                else str(input_path),
                "sha256": sha256(input_path),
            }
        ],
        "outputs": [
            {"path": str(path.relative_to(out)), "sha256": sha256(path)}
            for path in outputs
        ],
        "started_at": started.isoformat(),
        "finished_at": datetime.now(timezone.utc).isoformat(),
        "duration_s": round(time.perf_counter() - clock, 3),
    }
    (out / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )

    print(
        f"{EXPERIMENT}: n={summary['n']} mean={summary['mean']:.6g} "
        f"ci=[{summary['ci_low']:.6g}, {summary['ci_high']:.6g}]"
    )
    print(f"  summary: {summary_path.relative_to(root)}")
    print(f"  figure:  {figure_path.relative_to(root)}")
    print(f"  manifest:{' ' * 1}{out.name}/manifest.json")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
