# WAVE HUGS Video Fix Report

Generated: 2026-05-31

## Scope

- Project path requested: `/WAVE/projects/vipteam/smadduri/ml-hugs`
- Resolved working path observed by shell: `/WAVE/projects2/vipteam/smadduri/ml-hugs`
- Conda environment activated: `hugs_fix`
- `ffmpeg`: `/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix/bin/ffmpeg`
- `ffprobe`: `/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix/bin/ffprobe`
- Sequences processed: `citron`, `bike`
- No training, `main.py`, `sbatch`, deletion, package installation, config edits, checkpoint edits, or metric edits were performed.

## Run Directories

| Sequence | Latest/main run directory | Validation directory |
|---|---|---|
| `citron` | `output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04` | `output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val` |
| `bike` | `output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04` | `output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04/val` |

## PNG Inputs

| Sequence | `full_*.png` count | `human_*.png` count |
|---|---:|---:|
| `citron` | 45 | 45 |
| `bike` | 150 | 150 |

## MP4s Generated

| Sequence | MP4 | Generated | Size bytes | Approx size | ffprobe verification |
|---|---|---:|---:|---:|---|
| `citron` | `val/full_validation.mp4` | yes | 2160379 | 2.1M | readable, `mpeg4`, 2558x721, 45 frames, 1.5s |
| `citron` | `val/human_validation.mp4` | yes | 328538 | 321K | readable, `mpeg4`, 302x504, 45 frames, 1.5s |
| `bike` | `val/full_validation.mp4` | yes | 5061402 | 4.9M | readable, `mpeg4`, 2536x715, 150 frames, 5.0s |
| `bike` | `val/human_validation.mp4` | yes | 772903 | 755K | readable, `mpeg4`, 286x622, 150 frames, 5.0s |

## Commands Used

Commands were run after activating `hugs_fix` and resolving `ffmpeg` from the conda environment.

```bash
ffmpeg -y -framerate 30 -pattern_type glob -i "output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/full_*.png" -pix_fmt yuv420p "output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/full_validation.mp4"
ffmpeg -y -framerate 30 -pattern_type glob -i "output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/human_*.png" -pix_fmt yuv420p "output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/human_validation.mp4"
ffmpeg -y -framerate 30 -pattern_type glob -i "output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04/val/full_*.png" -pix_fmt yuv420p "output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04/val/full_validation.mp4"
ffmpeg -y -framerate 30 -pattern_type glob -i "output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04/val/human_*.png" -pix_fmt yuv420p "output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04/val/human_validation.mp4"
```

## Errors

No ffmpeg or ffprobe errors were observed during this video generation and verification pass.
