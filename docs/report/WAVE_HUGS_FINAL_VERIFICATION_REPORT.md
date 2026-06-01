# WAVE HUGS Final Verification Report

Generated: 2026-05-31

## Environment Summary

- Project path requested: `/WAVE/projects/vipteam/smadduri/ml-hugs`
- Resolved working path observed by shell: `/WAVE/projects2/vipteam/smadduri/ml-hugs`
- Host: `login02`
- User: `smadduri`
- Python: `/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix/bin/python`
- FFmpeg: `/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix/bin/ffmpeg`
- Output root: `output/human_scene/neuman`
- Target sequences: `lab`, `citron`, `seattle`, `bike`, `jogging`, `parkinglot`

No training, `main.py`, `sbatch`, deletion, package installation, config edits, checkpoint edits, metric edits, or output deletion were performed.

## Run Directories

| Sequence | Verified run directory |
|---|---|
| `lab` | `output/human_scene/neuman/lab/hugs_trimlp/demo-dataset.seq=lab/2026-05-13_14-49-36` |
| `citron` | `output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04` |
| `seattle` | `output/human_scene/neuman/seattle/hugs_trimlp/official_neuman_seattle/2026-05-14_16-43-15` |
| `bike` | `output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04` |
| `jogging` | `output/human_scene/neuman/jogging/hugs_trimlp/official_neuman_jogging/2026-05-14_16-43-37` |
| `parkinglot` | `output/human_scene/neuman/parkinglot/hugs_trimlp/official_neuman_parkinglot/2026-05-14_17-56-33` |

Note: the newest `results_train.json` anywhere under `output/human_scene/neuman/lab` is in `demo-dataset.seq=parkinglot/2026-05-13_20-53-48`. For this final per-sequence verification, the latest sequence-matching `lab` run was used: `demo-dataset.seq=lab/2026-05-13_14-49-36`.

## Artifact Presence Table

| Sequence | `human_final.pth` | `scene_final.pth` | `human_000000_splat.ply` | `scene_final_splat.ply` | `results_train.json` | `train.log` | `full_validation.mp4` | `human_validation.mp4` | `full_*.png` | `human_*.png` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `lab` | yes | yes | yes | yes | yes | yes | yes | yes | 150 | 150 |
| `citron` | yes | yes | yes | yes | yes | yes | yes | yes | 45 | 45 |
| `seattle` | yes | yes | yes | yes | yes | yes | yes | yes | 60 | 60 |
| `bike` | yes | yes | yes | yes | yes | yes | yes | yes | 150 | 150 |
| `jogging` | yes | yes | yes | yes | yes | yes | yes | yes | 150 | 150 |
| `parkinglot` | yes | yes | yes | yes | yes | yes | yes | yes | 60 | 60 |

## Validation MP4 Sizes

| Sequence | `val/full_validation.mp4` | `val/human_validation.mp4` |
|---|---:|---:|
| `lab` | 21M | 3.7M |
| `citron` | 2.1M | 324K |
| `seattle` | 13M | 1.7M |
| `bike` | 4.9M | 756K |
| `jogging` | 40M | 4.8M |
| `parkinglot` | 9.4M | 2.2M |

## Final Metrics

Metrics were read from the `final` entry in each selected `results_train.json`.

| Sequence | PSNR | SSIM | LPIPS | Human PSNR | Human SSIM | Human LPIPS |
|---|---:|---:|---:|---:|---:|---:|
| `lab` | 26.1544 | 0.9147 | 0.0718 | 19.0793 | 0.7622 | 0.1484 |
| `citron` | 25.4330 | 0.8555 | 0.0949 | 18.8190 | 0.6898 | 0.1345 |
| `seattle` | 26.0599 | 0.8421 | 0.1053 | 18.7983 | 0.6577 | 0.1400 |
| `bike` | 25.7229 | 0.8408 | 0.1038 | 19.8592 | 0.6766 | 0.1532 |
| `jogging` | 23.7213 | 0.7577 | 0.1927 | 17.5555 | 0.5725 | 0.2487 |
| `parkinglot` | 26.7305 | 0.8329 | 0.1445 | 19.2859 | 0.7113 | 0.1569 |

## Missing Artifacts

No required artifacts are missing from the selected per-sequence run directories.

The `citron` and `bike` validation MP4s were generated in the preceding video-fix step and are now present:

- `output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/full_validation.mp4`
- `output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/human_validation.mp4`
- `output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04/val/full_validation.mp4`
- `output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04/val/human_validation.mp4`

## Overall Status

READY
