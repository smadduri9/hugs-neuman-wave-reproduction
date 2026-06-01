#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path

SEQUENCES = ["lab", "citron", "seattle", "bike", "jogging", "parkinglot"]
METRIC_KEYS = ["hugs_psnr", "hugs_ssim", "hugs_lpips", "hugs_human_psnr", "hugs_human_ssim", "hugs_human_lpips"]


def load_artifact_index(path: Path) -> dict[str, dict[str, str]]:
    with path.open(newline="") as f:
        return {row["sequence"]: row for row in csv.DictReader(f)}


def ordered_steps(results: dict) -> list[str]:
    steps = [k for k in results if k != "final"]
    steps.sort(key=lambda x: int(x) if x.isdigit() else 10**9)
    if "final" in results:
        steps.append("final")
    return steps


def main() -> int:
    parser = argparse.ArgumentParser(description="Collect HUGS validation metrics into clean CSV summaries.")
    parser.add_argument("--project-root", type=Path, default=Path("/WAVE/projects/vipteam/smadduri/ml-hugs"))
    parser.add_argument("--artifact-index", type=Path, default=Path("results/wave_hugs_artifact_index.csv"))
    parser.add_argument("--out-dir", type=Path, default=Path("results"))
    args = parser.parse_args()

    args.out_dir.mkdir(parents=True, exist_ok=True)
    index = load_artifact_index(args.artifact_index)
    final_rows = []
    curve_rows = []

    for seq in SEQUENCES:
        row = index.get(seq)
        if not row:
            print(f"Skipping {seq}: no artifact-index row")
            continue
        rel_json = row.get("results_train_json", "")
        json_path = args.project_root / rel_json
        if not json_path.exists():
            print(f"Skipping {seq}: missing {json_path}")
            continue
        data = json.loads(json_path.read_text())
        for step in ordered_steps(data):
            metrics = data[step]
            step_numeric = 15000 if step == "final" else int(step)
            curve_rows.append({
                "sequence": seq,
                "step": step,
                "step_numeric": step_numeric,
                **{k: metrics.get(k, "") for k in METRIC_KEYS},
                "source_results_json": rel_json,
                "source_run_dir": row.get("run_dir", ""),
            })
        if "final" in data:
            metrics = data["final"]
            final_rows.append({
                "sequence": seq,
                **{k: metrics.get(k, "") for k in METRIC_KEYS},
                "source_results_json": rel_json,
                "source_run_dir": row.get("run_dir", ""),
            })

    with (args.out_dir / "wave_hugs_final_metrics.csv").open("w", newline="") as f:
        fieldnames = ["sequence", *METRIC_KEYS, "source_results_json", "source_run_dir"]
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader(); writer.writerows(final_rows)

    with (args.out_dir / "wave_hugs_validation_curves.csv").open("w", newline="") as f:
        fieldnames = ["sequence", "step", "step_numeric", *METRIC_KEYS, "source_results_json", "source_run_dir"]
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader(); writer.writerows(curve_rows)

    print(f"Wrote {len(final_rows)} final rows and {len(curve_rows)} curve rows to {args.out_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
