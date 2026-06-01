# WAVE HUGS State Report

Generated: 2026-05-31

## Scope

- Project path requested: `/WAVE/projects/vipteam/smadduri/ml-hugs`
- Resolved working path observed by shell: `/WAVE/projects2/vipteam/smadduri/ml-hugs`
- Conda environment: `hugs_fix`
- Python path: `~/.conda/envs/hugs_fix/bin/python`
- Output root inspected: `output/human_scene/neuman`
- Target sequences: `lab`, `citron`, `seattle`, `bike`, `jogging`, `parkinglot`
- No training commands, `main.py`, `sbatch`, deletion, config edits, or Slurm submissions were run.

## Output Directory Summary

`output/human_scene/neuman` exists and is about `59G`.

Top-level sequence folders found:

| Sequence | Folder exists | Approx size | Notes |
|---|---:|---:|---|
| `lab` | yes | `37G` | Contains multiple historical lab runs plus an older demo sweep stored under `lab/hugs_trimlp/demo-dataset.seq=*`. |
| `citron` | yes | `4.3G` | Contains one failed early run and one later run with final checkpoints/metrics. |
| `seattle` | yes | `4.3G` | Contains final checkpoints, metrics, rendered validation images, and validation MP4s. |
| `bike` | yes | `4.4G` | Contains one failed early run and one later run with final checkpoints/metrics. |
| `jogging` | yes | `4.7G` | Contains final checkpoints, metrics, rendered validation images, and validation MP4s. |
| `parkinglot` | yes | `4.4G` | Contains final checkpoints, metrics, rendered validation images, and validation MP4s. |

## Per-sequence State

| Sequence | Latest/main run directory | Checkpoints/models | `.ply` files | Rendered images | Videos | Metrics | Logs | State | Likely next action |
|---|---|---:|---:|---:|---:|---:|---:|---|---|
| `lab` | `output/human_scene/neuman/lab/hugs_trimlp/demo-dataset.seq=lab/2026-05-13_14-49-36` | 4 ckpt `.pth`, including `human_final.pth` and `scene_final.pth`; 15 eval `.pth` | 4 | 300 val PNG + 15 train PNG | 2 validation MP4 | `results_train.json`; also root CSV rows exist | 1 run log for this run; many older logs | Complete for training/eval artifacts; auxiliary ffmpeg video creation reported errors | No rerun needed unless missing auxiliary animation/canon MP4s are required. |
| `citron` | `output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04` | 4 ckpt `.pth`, including `human_final.pth` and `scene_final.pth`; 15 eval `.pth` | 4 | 90 val PNG + 15 train PNG | 0 MP4 in official run directory | `results_train.json` | 2 run logs including one failed early attempt | Training/eval now appears complete after AMASS file restoration; video artifacts incomplete | Do not retrain just to inspect; if videos are needed, rerun only a video/ffmpeg encode step after confirming ffmpeg path/module. |
| `seattle` | `output/human_scene/neuman/seattle/hugs_trimlp/official_neuman_seattle/2026-05-14_16-43-15` | 4 ckpt `.pth`, including `human_final.pth` and `scene_final.pth`; 15 eval `.pth` | 4 | 120 val PNG + 15 train PNG | 2 validation MP4 | `results_train.json`; included in real-completed metrics CSV | 1 run log | Complete for training/eval and validation videos; auxiliary ffmpeg video creation reported errors | No rerun needed unless auxiliary animation/canon MP4s are required. |
| `bike` | `output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04` | 4 ckpt `.pth`, including `human_final.pth` and `scene_final.pth`; 15 eval `.pth` | 4 | 300 val PNG + 15 train PNG | 0 MP4 in official run directory | `results_train.json` | 2 run logs including one failed early attempt | Training/eval now appears complete after AMASS file restoration; video artifacts incomplete | Do not retrain just to inspect; if videos are needed, rerun only a video/ffmpeg encode step after confirming ffmpeg path/module. |
| `jogging` | `output/human_scene/neuman/jogging/hugs_trimlp/official_neuman_jogging/2026-05-14_16-43-37` | 4 ckpt `.pth`, including `human_final.pth` and `scene_final.pth`; 15 eval `.pth` | 4 | 300 val PNG + 15 train PNG | 2 validation MP4 | `results_train.json`; included in real-completed metrics CSV | 1 run log | Complete for training/eval and validation videos; auxiliary ffmpeg video creation reported errors | No rerun needed unless auxiliary animation/canon MP4s are required. |
| `parkinglot` | `output/human_scene/neuman/parkinglot/hugs_trimlp/official_neuman_parkinglot/2026-05-14_17-56-33` | 4 ckpt `.pth`, including `human_final.pth` and `scene_final.pth`; 15 eval `.pth` | 4 | 120 val PNG + 15 train PNG | 2 validation MP4 | `results_train.json`; included in real-completed metrics CSV | 1 run log | Complete for training/eval and validation videos; auxiliary ffmpeg video creation reported errors | No rerun needed unless auxiliary animation/canon MP4s are required. |

No target sequence output folder is completely missing.

## Final Metrics Found

Per-run `results_train.json` final metrics from the latest/main run directories:

| Sequence | PSNR | SSIM | LPIPS | Human PSNR | Human SSIM | Human LPIPS |
|---|---:|---:|---:|---:|---:|---:|
| `lab` | 26.1544 | 0.9147 | 0.0718 | 19.0793 | 0.7622 | 0.1484 |
| `citron` | 25.4330 | 0.8555 | 0.0949 | 18.8190 | 0.6898 | 0.1345 |
| `seattle` | 26.0599 | 0.8421 | 0.1053 | 18.7983 | 0.6577 | 0.1400 |
| `bike` | 25.7229 | 0.8408 | 0.1038 | 19.8592 | 0.6766 | 0.1532 |
| `jogging` | 23.7213 | 0.7577 | 0.1927 | 17.5555 | 0.5725 | 0.2487 |
| `parkinglot` | 26.7305 | 0.8329 | 0.1445 | 19.2859 | 0.7113 | 0.1569 |

Root metric files found:

- `official_hugs_metrics_1443487.csv`: contains rows for all six sequence names, but appears tied to the older lab/demo sweep under `output/human_scene/neuman/lab/...`.
- `official_hugs_real_completed_metrics.csv`: contains `lab`, `seattle`, `jogging`, and `parkinglot` as `real_completed`; it does not include the later successful `citron` and `bike` reruns.

## Key Artifacts

Common final checkpoint files in completed run directories:

- `ckpt/human_final.pth`
- `ckpt/scene_final.pth`
- `ckpt/human_014998.pth`
- `ckpt/scene_014998.pth`

Common mesh files in completed run directories:

- `meshes/scene_000000_splat.ply`
- `meshes/human_000000_splat.ply`
- `meshes/scene_014998_splat.ply`
- `meshes/scene_final_splat.ply`

Validation videos found in the official per-sequence directories:

- `seattle`: `val/full_validation.mp4`, `val/human_validation.mp4`
- `jogging`: `val/full_validation.mp4`, `val/human_validation.mp4`
- `parkinglot`: `val/full_validation.mp4`, `val/human_validation.mp4`
- `lab`: `val/full_validation.mp4`, `val/human_validation.mp4` in the latest lab run
- `citron`: none in the later official rerun directory
- `bike`: none in the later official rerun directory

The older lab/demo sweep under `output/human_scene/neuman/lab/hugs_trimlp/demo-dataset.seq=*` also contains validation MP4s for all six sequence names, but those are stored beneath the `lab` output tree and should not be confused with the later official per-sequence output roots.

## Root Slurm and Output Logs

Requested root log patterns inspected:

- `official_hugs_lab_1443487.out`
- `official_hugs_lab_1443487.err`
- `official_hugs_neuman_1444637_0.out`
- `official_hugs_neuman_1444637_0.err`
- `official_hugs_neuman_1444637_1.out`
- `official_hugs_neuman_1444637_1.err`
- `official_hugs_neuman_1444637_2.out`
- `official_hugs_neuman_1444637_2.err`
- `official_hugs_neuman_1444637_3.out`
- `official_hugs_neuman_1444637_3.err`
- `official_hugs_neuman_1444637_4.out`
- `official_hugs_neuman_1444637_4.err`
- Other root `*.out`, `*.err`, and `*.log` files were also scanned.
- No root `slurm-*.out` files were found.

Additional relevant later rerun logs found by `*.out`/`*.err` scan:

- `official_hugs_neuman_1445719_0.out`
- `official_hugs_neuman_1445719_0.err`
- `official_hugs_neuman_1445719_2.out`
- `official_hugs_neuman_1445719_2.err`

## Errors Found

Older AMASS-related failures:

- `official_hugs_neuman_1444637_0.err` failed with:
  - `FileNotFoundError: [Errno 2] No such file or directory: './data/MPI_mosh/00093/irish_dance_poses.npz'`
- `official_hugs_neuman_1444637_2.err` failed with:
  - `FileNotFoundError: [Errno 2] No such file or directory: './data/MPI_mosh/50002/misc_poses.npz'`

Those AMASS files now exist:

- `data/MPI_mosh/00093/irish_dance_poses.npz` (`2016224` bytes)
- `data/MPI_mosh/50002/misc_poses.npz` (`630784` bytes)

Repeated video-generation issue:

- Many `.err` files report `/bin/sh: line 1: /usr/bin/ffmpeg: No such file or directory`.
- This appears during `hugs.utils.general:create_video` for auxiliary `anim_*` and `canon_*` MP4 creation.
- It did not prevent final checkpoints and `results_train.json` from being written in the successful runs.
- It likely explains missing official MP4s for the later `citron` and `bike` reruns.

Other historical root log failures:

- `run_hugs_lab_20260511_183932.log`: `ValueError: numpy.dtype size changed, may indicate binary incompatibility`.
- `run_hugs_lab_20260511_184149.log`: missing `data/neuman/dataset/lab/4d_humans/smpl_optimized_aligned_scale.npz`.
- `run_hugs_lab_20260511_185545.log`: missing `./data/SFU/0008/0008_ChaCha001_poses.npz`.
- `run_hugs_lab_20260511_191134.log`: `ModuleNotFoundError: No module named 'chumpy'`.
- `overnight_hugs_lbs0_1440801.out`: ended with `EXIT_CODE=1`.
- `overnight_hugs_lbs0_1443454.err`: Slurm cancellation message for job `1443454`.

## Overall Assessment

- Training/evaluation artifacts appear complete for all six target sequences: each has final human/scene checkpoints, eval checkpoint files, mesh `.ply` files, validation renders, a `train.log`, and a `results_train.json` in a latest/main run directory.
- `lab`, `seattle`, `jogging`, and `parkinglot` also have validation MP4s in their main/latest run directories.
- `citron` and `bike` no longer appear blocked by missing AMASS files, because later `1445719` reruns produced final artifacts, but their official run directories do not contain validation MP4s.
- The main remaining artifact gap is video generation, especially for `citron` and `bike`, likely caused by the hardcoded/missing `/usr/bin/ffmpeg` path.
