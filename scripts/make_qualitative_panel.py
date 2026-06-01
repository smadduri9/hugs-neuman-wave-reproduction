#!/usr/bin/env python3
from __future__ import annotations

import argparse
from pathlib import Path

SEQUENCES = ["lab", "citron", "seattle", "bike", "jogging", "parkinglot"]
COLUMNS = [("ground_truth.png", "Ground truth"), ("full_reconstruction.png", "Full reconstruction"), ("human_reconstruction.png", "Human reconstruction")]


def main() -> int:
    parser = argparse.ArgumentParser(description="Build a compact qualitative panel from selected exported PNGs.")
    parser.add_argument("--input-dir", type=Path, default=Path("figures/qualitative"))
    parser.add_argument("--output", type=Path, default=Path("figures/qualitative_panel.png"))
    args = parser.parse_args()

    from PIL import Image, ImageDraw, ImageFont

    thumbs = []
    for seq in SEQUENCES:
        row = []
        for fname, _ in COLUMNS:
            path = args.input_dir / seq / fname
            if not path.exists():
                raise SystemExit(f"Missing qualitative image: {path}")
            img = Image.open(path).convert("RGB")
            img.thumbnail((320, 220))
            row.append(img.copy())
        thumbs.append(row)

    label_h = 34
    cell_w = max(img.width for row in thumbs for img in row) + 20
    cell_h = max(img.height for row in thumbs for img in row) + label_h + 16
    canvas = Image.new("RGB", (cell_w * (len(COLUMNS)+1), cell_h * (len(SEQUENCES)+1)), "white")
    draw = ImageDraw.Draw(canvas)
    font = ImageFont.load_default()

    for j, (_, label) in enumerate(COLUMNS, start=1):
        draw.text((j*cell_w + 10, 10), label, fill="black", font=font)
    for i, seq in enumerate(SEQUENCES, start=1):
        draw.text((10, i*cell_h + 10), seq, fill="black", font=font)
        for j, img in enumerate(thumbs[i-1], start=1):
            x = j*cell_w + (cell_w - img.width)//2
            y = i*cell_h + label_h
            canvas.paste(img, (x, y))

    args.output.parent.mkdir(parents=True, exist_ok=True)
    canvas.save(args.output)
    print(f"Wrote {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
