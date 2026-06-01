#!/usr/bin/env python3
from __future__ import annotations

import argparse
import csv
from collections import defaultdict
from pathlib import Path

SEQUENCES = ["lab", "citron", "seattle", "bike", "jogging", "parkinglot"]


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="") as f:
        return list(csv.DictReader(f))


def as_float(value: str) -> float:
    return float(value) if value not in (None, "", "NA") else float("nan")


def plot_bars(ax, rows, keys, title, ylabel):
    x = range(len(rows))
    width = 0.25
    for i, (key, label) in enumerate(keys):
        vals = [as_float(r[key]) for r in rows]
        offsets = [v + (i - (len(keys)-1)/2)*width for v in x]
        ax.bar(offsets, vals, width=width, label=label)
    ax.set_xticks(list(x), [r["sequence"] for r in rows], rotation=30, ha="right")
    ax.set_title(title)
    ax.set_ylabel(ylabel)
    ax.grid(axis="y", alpha=0.25)
    ax.legend()


def main() -> int:
    parser = argparse.ArgumentParser(description="Regenerate metric figures from summary CSVs.")
    parser.add_argument("--results-dir", type=Path, default=Path("results"))
    parser.add_argument("--figures-dir", type=Path, default=Path("figures"))
    args = parser.parse_args()
    args.figures_dir.mkdir(parents=True, exist_ok=True)

    import matplotlib.pyplot as plt

    final_rows = read_csv(args.results_dir / "wave_hugs_final_metrics.csv")
    final_rows.sort(key=lambda r: SEQUENCES.index(r["sequence"]) if r["sequence"] in SEQUENCES else 999)
    gap_rows = read_csv(args.results_dir / "wave_hugs_metric_gaps.csv")
    gap_rows.sort(key=lambda r: SEQUENCES.index(r["sequence"]) if r["sequence"] in SEQUENCES else 999)
    curve_rows = read_csv(args.results_dir / "wave_hugs_validation_curves.csv")

    fig, ax = plt.subplots(figsize=(9, 4.8))
    plot_bars(ax, final_rows, [("hugs_psnr", "PSNR"), ("hugs_ssim", "SSIM"), ("hugs_lpips", "LPIPS")], "Full-scene final metrics", "Metric value")
    fig.tight_layout(); fig.savefig(args.figures_dir / "full_scene_metrics.png", dpi=200); plt.close(fig)

    fig, ax = plt.subplots(figsize=(9, 4.8))
    plot_bars(ax, final_rows, [("hugs_human_psnr", "Human PSNR"), ("hugs_human_ssim", "Human SSIM"), ("hugs_human_lpips", "Human LPIPS")], "Human-region final metrics", "Metric value")
    fig.tight_layout(); fig.savefig(args.figures_dir / "human_region_metrics.png", dpi=200); plt.close(fig)

    fig, ax = plt.subplots(figsize=(9, 4.8))
    plot_bars(ax, gap_rows, [("psnr_gap_full_minus_human", "PSNR gap"), ("ssim_gap_full_minus_human", "SSIM gap"), ("lpips_gap_human_minus_full", "LPIPS gap")], "Human vs full-scene metric gaps", "Gap value")
    fig.tight_layout(); fig.savefig(args.figures_dir / "human_vs_full_gap.png", dpi=200); plt.close(fig)

    grouped = defaultdict(list)
    for row in curve_rows:
        grouped[row["sequence"]].append(row)
    for rows in grouped.values():
        rows.sort(key=lambda r: int(r["step_numeric"]))

    curve_specs = [
        ("validation_psnr_curves.png", "hugs_psnr", "hugs_human_psnr", "Validation PSNR curves", "PSNR"),
        ("validation_ssim_curves.png", "hugs_ssim", "hugs_human_ssim", "Validation SSIM curves", "SSIM"),
        ("validation_lpips_curves.png", "hugs_lpips", "hugs_human_lpips", "Validation LPIPS curves", "LPIPS"),
    ]
    for fname, full_key, human_key, title, ylabel in curve_specs:
        fig, ax = plt.subplots(figsize=(9, 5.2))
        for seq in SEQUENCES:
            rows = grouped.get(seq, [])
            if not rows:
                continue
            xs = [int(r["step_numeric"]) for r in rows]
            ax.plot(xs, [as_float(r[full_key]) for r in rows], label=f"{seq} full")
            ax.plot(xs, [as_float(r[human_key]) for r in rows], linestyle="--", alpha=0.8, label=f"{seq} human")
        ax.set_title(title)
        ax.set_xlabel("Validation step")
        ax.set_ylabel(ylabel)
        ax.grid(alpha=0.25)
        ax.legend(ncol=2, fontsize=8)
        fig.tight_layout(); fig.savefig(args.figures_dir / fname, dpi=200); plt.close(fig)

    print(f"Wrote metric plots to {args.figures_dir}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
