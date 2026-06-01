#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
from pathlib import Path

SEQUENCES = ["lab", "citron", "seattle", "bike", "jogging", "parkinglot"]
EXPECTED_COLUMNS = [
    "results_train_json",
    "train_log",
    "full_validation_mp4",
    "human_validation_mp4",
    "human_final_pth",
    "scene_final_pth",
    "human_splat_ply",
    "scene_splat_ply",
]


def read_artifact_index(path: Path) -> dict[str, dict[str, str]]:
    with path.open(newline="") as f:
        return {row["sequence"]: row for row in csv.DictReader(f)}


def main() -> int:
    parser = argparse.ArgumentParser(description="Verify selected HUGS output artifacts.")
    parser.add_argument("--project-root", type=Path, default=Path("/WAVE/projects/vipteam/smadduri/ml-hugs"))
    parser.add_argument("--artifact-index", type=Path, default=Path("results/wave_hugs_artifact_index.csv"))
    args = parser.parse_args()

    if not args.artifact_index.exists():
        raise SystemExit(f"Artifact index not found: {args.artifact_index}")

    rows = read_artifact_index(args.artifact_index)
    missing_any = False
    for seq in SEQUENCES:
        row = rows.get(seq)
        if not row:
            print(f"{seq}: MISSING from artifact index")
            missing_any = True
            continue
        missing = []
        for col in EXPECTED_COLUMNS:
            rel = row.get(col, "")
            if not rel or not (args.project_root / rel).exists():
                missing.append(col)
        for count_col, dir_name in [("full_png_count", "full validation PNGs"), ("human_png_count", "human validation PNGs")]:
            try:
                count = int(row.get(count_col, "0") or 0)
            except ValueError:
                count = 0
            if count <= 0:
                missing.append(dir_name)
        if missing:
            missing_any = True
            print(f"{seq}: MISSING {', '.join(missing)}")
        else:
            print(f"{seq}: OK ({row['run_dir']})")
    return 1 if missing_any else 0


if __name__ == "__main__":
    raise SystemExit(main())
