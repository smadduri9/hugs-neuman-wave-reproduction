# HUGS-Based Human-Scene Reconstruction Using 3D Gaussian Splatting

This repository is a clean reproducibility companion for a Master's thesis project on HUGS-based human-scene reconstruction using 3D Gaussian Splatting. The experiments used Apple's official `ml-hugs` reference implementation on the WAVE HPC environment and evaluated six NeuMan sequences: `lab`, `citron`, `seattle`, `bike`, `jogging`, and `parkinglot`.

The repository contains WAVE replication notes, Slurm/script wrappers, environment captures, metrics summaries, selected qualitative panels, generated plots, and documentation. It does not vendor the full Apple `ml-hugs` source tree and does not include raw datasets, SMPL/AMASS/body-model assets, checkpoints, full validation PNG folders, videos, or large `.ply` splat files.

## Code Links

- Official HUGS implementation: <https://github.com/apple/ml-hugs>
- Reproducibility/wrapper repository: **TODO after GitHub repo creation**

## Dataset

NeuMan is a human-scene reconstruction dataset/setup based on monocular videos. Each sequence is a real video scene with a moving human and surrounding environment. The task is to reconstruct both the articulated human foreground and the static or mostly static scene background.

This project used the NeuMan sequences `lab`, `citron`, `seattle`, `bike`, `jogging`, and `parkinglot`. Local preprocessing artifacts used by HUGS include RGB frames, segmentation/DensePose-related outputs, monocular depth, sparse COLMAP data, and estimated 4D human pose outputs when available. The raw NeuMan data and restricted body-model assets are not included here because of size and licensing constraints.

Dataset summary from the local WAVE filesystem:

| Sequence | Input Summary | Full Val PNGs | Human Val PNGs |
|---|---|---:|---:|
| lab | images=103; segmentations=103; mono_depth=103; sparse_colmap=True; 4d_humans=True; vitpose_out=True | 150 | 150 |
| citron | images=37; segmentations=37; mono_depth=37; sparse_colmap=True; 4d_humans=True; vitpose_out=True | 45 | 45 |
| seattle | images=41; segmentations=41; mono_depth=41; sparse_colmap=True; 4d_humans=True; vitpose_out=True | 60 | 60 |
| bike | images=104; segmentations=104; mono_depth=104; sparse_colmap=True; 4d_humans=True; vitpose_out=True | 150 | 150 |
| jogging | images=102; segmentations=102; mono_depth=102; sparse_colmap=True; 4d_humans=True; vitpose_out=True | 150 | 150 |
| parkinglot | images=42; segmentations=42; mono_depth=42; sparse_colmap=True; 4d_humans=True; vitpose_out=True | 60 | 60 |

These are filesystem counts from the completed WAVE project, not a claim about the original paper's train/test split.

## WAVE Environment

The completed runs were performed under the WAVE HPC environment. The detected/captured environment metadata is in `environment/`.

Observed values:

- Conda environment: `hugs_fix`
- Python: `3.9.25`
- PyTorch: `2.4.1`
- PyTorch CUDA runtime: `12.1`
- PyTorch3D: `0.7.8`
- FFmpeg: `/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix/bin/ffmpeg`, version `4.3`
- Slurm scripts used WAVE modules `CUDA/12.2.1` and `Anaconda3/2024.02-1`
- The login-node probe reported `torch.cuda.is_available() == False`; GPU availability should be checked inside a Slurm GPU allocation.

## Setup On WAVE

Clone Apple's HUGS repository:

```bash
git clone https://github.com/apple/ml-hugs.git
cd ml-hugs
```

Create or activate a HUGS environment. The original Apple setup script targets an older Python/PyTorch/CUDA stack; the completed WAVE runs used an existing environment named `hugs_fix` with PyTorch 2.4.1, CUDA 12.1 runtime packages, and PyTorch3D 0.7.8.

```bash
module purge
module load CUDA/12.2.1
module load Anaconda3/2024.02-1
source /WAVE/apps/el8/packages/Anaconda3/2024.02-1/app/etc/profile.d/conda.sh
conda activate /WAVE/users2/unix/smadduri/.conda/envs/hugs_fix

export CUDA_HOME=/WAVE/apps/el8/packages/CUDA/12.2.1/app
export PATH=$CONDA_PREFIX/bin:$CUDA_HOME/bin:$PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib64:${LD_LIBRARY_PATH:-}
export PYTHONNOUSERSITE=1
export MAX_JOBS=4
export TORCH_CUDA_ARCH_LIST="7.0"
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True
```

Install requirements and CUDA extensions as needed:

```bash
pip install -r requirements.txt
pip install submodules/diff-gaussian-rasterization
pip install submodules/simple-knn
pip install git+https://github.com/mattloper/chumpy.git
```

Place the NeuMan data and required body-model/pose assets in the expected `ml-hugs` paths. For these runs, HUGS expected paths such as:

```text
data/neuman/dataset/<sequence>/images
data/neuman/dataset/<sequence>/sparse
data/neuman/dataset/<sequence>/4d_humans/poses.npz
data/neuman/dataset/<sequence>/4d_humans/poses_optimized.npz
data/neuman/dataset/<sequence>/4d_humans/smpl_optimized_aligned_scale.npz
data/neuman/dataset/<sequence>/4d_humans/sam_segmentations
data/SFU/0008/0008_ChaCha001_poses.npz
```

Run one sequence from this wrapper repo:

```bash
export PROJECT_ROOT=/WAVE/projects/vipteam/smadduri/ml-hugs
bash scripts/run_hugs_sequence.sh lab
```

Submit all six sequences through Slurm:

```bash
bash scripts/run_all_sequences.sh submit
```

Or run all six sequentially in the current shell/session:

```bash
bash scripts/run_all_sequences.sh run
```

Verify expected outputs:

```bash
python scripts/verify_outputs.py \
  --project-root /WAVE/projects/vipteam/smadduri/ml-hugs \
  --artifact-index results/wave_hugs_artifact_index.csv
```

Collect metrics from available `results_train.json` files:

```bash
python scripts/collect_metrics.py \
  --project-root /WAVE/projects/vipteam/smadduri/ml-hugs \
  --artifact-index results/wave_hugs_artifact_index.csv \
  --out-dir results
```

Regenerate plots:

```bash
python scripts/make_metric_plots.py --results-dir results --figures-dir figures
python scripts/make_qualitative_panel.py --input-dir figures/qualitative --output figures/qualitative_panel.png
```

## Expected Output Artifacts

For each selected sequence, a completed HUGS run should include:

```text
ckpt/human_final.pth
ckpt/scene_final.pth
meshes/human_000000_splat.ply
meshes/scene_final_splat.ply
results_train.json
train.log
val/full_*.png
val/human_*.png
val/full_validation.mp4, if generated
val/human_validation.mp4, if generated
```

The selected verified run directories are listed in `results/wave_hugs_artifact_index.csv`.

## Results Summary

Final validation metrics from the selected WAVE runs:

| Sequence | Full PSNR | Full SSIM | Full LPIPS | Human PSNR | Human SSIM | Human LPIPS |
|---|---:|---:|---:|---:|---:|---:|
| lab | 26.1544 | 0.9147 | 0.0718 | 19.0793 | 0.7622 | 0.1484 |
| citron | 25.4330 | 0.8555 | 0.0949 | 18.8190 | 0.6898 | 0.1345 |
| seattle | 26.0599 | 0.8421 | 0.1053 | 18.7983 | 0.6577 | 0.1400 |
| bike | 25.7229 | 0.8408 | 0.1038 | 19.8592 | 0.6766 | 0.1532 |
| jogging | 23.7213 | 0.7577 | 0.1927 | 17.5555 | 0.5725 | 0.2487 |
| parkinglot | 26.7305 | 0.8329 | 0.1445 | 19.2859 | 0.7113 | 0.1569 |

Full-scene metrics are consistently better than human-region metrics. The human foreground is harder because it is articulated, deformable, affected by pose changes, self-occlusion, and boundary ambiguity. The curves in `results/wave_hugs_validation_curves.csv` and `figures/validation_*_curves.png` are validation metric curves, not training-loss curves; the available logs did not contain per-step training losses.

## Reproducibility Notes

This repository documents an applied reproduction/analysis of completed HUGS baseline runs. It does not claim a new method, does not claim a new ablation study, and does not include raw NeuMan data, SMPL, AMASS, large checkpoints, full validation PNG dumps, or full output videos. It also does not claim exact reproduction of every paper number unless the exact original configuration, preprocessing, and splits are independently verified.

## Repository Contents

- `README.md`: professor-facing overview and WAVE replication instructions.
- `AUDIT.md`: audit summary of the original WAVE project and excluded assets.
- `environment/`: captured conda, Python, PyTorch, CUDA, module, FFmpeg, and GPU metadata where available.
- `scripts/`: small reproducibility and analysis scripts.
- `slurm/`: WAVE Slurm scripts and per-sequence wrappers.
- `configs/`: HUGS config snapshots used for the WAVE runs.
- `results/`: metrics CSVs and artifact indexes generated from completed runs.
- `figures/`: selected qualitative PNGs and regenerated metric plots.
- `docs/report/`: report-support notes and verification summaries.
- `docs/presentation/`: placeholder directory for future presentation files; no presentation file was found during the audit.
- `patches/`: local source-code patch against Apple `ml-hugs`.

## Citations And Links

- 3D Gaussian Splatting: Kerbl et al., "3D Gaussian Splatting for Real-Time Radiance Field Rendering". Project: <https://repo-sam.inria.fr/fungraph/3d-gaussian-splatting/>
- HUGS: "Human Gaussian Splats" / Apple `ml-hugs`. Repository: <https://github.com/apple/ml-hugs>
- Apple HUGS project page: <https://machinelearning.apple.com/research/hugs>
- NeuMan: "NeuMan: Neural Human Radiance Field from a Single Video". Project: <https://machinelearning.apple.com/research/neuman>

## How To Cite / Report Usage

This repository was used as the reproducibility/code companion for the thesis report, documenting the WAVE environment, scripts, metrics summaries, selected visual outputs, and replication steps for HUGS-based NeuMan human-scene reconstruction experiments.
