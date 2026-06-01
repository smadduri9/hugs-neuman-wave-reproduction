# WAVE Project Audit Summary

Source project: `/WAVE/projects/vipteam/smadduri/ml-hugs`  
Resolved shell path observed by git: `/WAVE/projects2/vipteam/smadduri/ml-hugs`  
Upstream remote: `https://github.com/apple/ml-hugs.git`  
Output root audited: `output/human_scene/neuman`

## Original Apple HUGS Code

The source tree is an Apple `ml-hugs` checkout. The original code lives primarily in:

- `main.py`
- `hugs/`
- `cfg_files/`
- `scripts/`
- `submodules/diff-gaussian-rasterization/`
- `submodules/simple-knn/`
- Apple project files such as `README.md`, `LICENSE`, `ACKNOWLEDGEMENTS`, and `requirements.txt`

This wrapper repository does not vendor the full Apple code. It links to the official repository and records the local patch separately.

## Local Modification Compared With Upstream

One tracked source file is modified:

- `hugs/utils/general.py`: video creation was changed from `/usr/bin/ffmpeg` to `ffmpeg`, allowing the WAVE conda environment's FFmpeg executable to be used.

The diff is preserved in `patches/ml_hugs_local_changes.patch`.

## Safe To Commit

The following small, thesis/reproducibility-focused files were staged:

- Summary CSVs from `thesis_figures_data/`
- Selected qualitative PNG panels from `thesis_qualitative_export/`
- WAVE verification/report markdown files
- Slurm submission snapshots and clean per-sequence wrappers
- Small reproducibility scripts in `scripts/`
- Config snapshots from `cfg_files/release/neuman/` and generated official sequence configs when present
- Environment metadata captured under `environment/`
- Patch file for local Apple-code change

## Too Large To Commit

These are intentionally excluded:

- `output/` (~58 GiB), including checkpoints, validation image dumps, MP4 videos, and PLY splats
- `official_hugs_real_completed_4seq_results.tar.gz` (~4.5 GiB)
- `official_downloads/neuman_data.zip` (~4.2 GiB)
- `data/` (~6.1 GiB)
- `hugs_download_package_1443487.tar.gz` (~141 MiB)
- `hugs_4seq_view_package.tar.gz` (~93 MiB)
- large Slurm `.out`/`.err` logs, except summarized report notes

Large examples found under `output/human_scene/neuman` include `scene_final.pth` files around 1.4-1.5 GiB and `scene_final_splat.ply` files around 500 MiB.

## License-Restricted Or Private Assets

Do not commit these without checking upstream licenses and permissions:

- NeuMan raw/preprocessed datasets under `data/neuman/`
- SMPL/body-model files under `data/body_models/`, `models/smpl/`, or equivalent paths
- AMASS/SFU pose assets such as `data/SFU/...`
- Apple HUGS pretrained model packages
- Any downloaded assets under `official_downloads/` or unpacked dataset/model directories

## Ignored By Design

The repo `.gitignore` blocks datasets, body models, checkpoints, PLY splats, videos, archive packages, validation image dumps, raw logs, caches, environments, and secrets.

## Purpose Unclear Or Not Staged

The following items were observed but not staged because they are older experiments, package exports, large logs, or intermediate downloads:

- `hugs_download_package/`
- `hugs_4seq_view_package/`
- `official_unpack/`
- `official_downloads/`
- older `overnight_*`, `train_hugs_*`, and early `run_hugs_lab_*` logs
- `hugs_final_preview_sheet.jpg`

They may be useful locally for provenance, but they are not needed for a clean GitHub reproducibility companion.
