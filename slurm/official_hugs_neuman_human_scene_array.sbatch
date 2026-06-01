#!/bin/bash
#SBATCH --job-name=hugs_neuman_official
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1
#SBATCH --constraint=v100
#SBATCH --cpus-per-task=8
#SBATCH --mem=96G
#SBATCH --time=06:00:00
#SBATCH --array=0-4
#SBATCH --output=official_hugs_neuman_%A_%a.out
#SBATCH --error=official_hugs_neuman_%A_%a.err

set -euo pipefail

cd /WAVE/projects/vipteam/smadduri/ml-hugs

module purge
module load CUDA/12.2.1
module load Anaconda3/2024.02-1
source /WAVE/apps/el8/packages/Anaconda3/2024.02-1/app/etc/profile.d/conda.sh

export MY_ENV=/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix
conda activate $MY_ENV

export CUDA_HOME=/WAVE/apps/el8/packages/CUDA/12.2.1/app
export PATH=$MY_ENV/bin:$CUDA_HOME/bin:$PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib64:${LD_LIBRARY_PATH:-}
export PYTHONNOUSERSITE=1
unset LD_PRELOAD

export MAX_JOBS=4
export TORCH_CUDA_ARCH_LIST="7.0"
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True

SEQS=(citron seattle bike jogging parkinglot)
seq=${SEQS[$SLURM_ARRAY_TASK_ID]}

echo "============================================================"
echo "OFFICIAL HUGS NEUMAN HUMAN+SCENE RUN"
echo "Sequence: $seq"
echo "Array task: $SLURM_ARRAY_TASK_ID"
echo "Job ID: $SLURM_JOB_ID"
echo "Node: $(hostname)"
echo "Start time: $(date)"
echo "============================================================"

which python
which ffmpeg || true
nvidia-smi

echo "===== VERIFY DATA FOR $seq ====="
test -d data/neuman/dataset/$seq/4d_humans
test -f data/neuman/dataset/$seq/4d_humans/poses.npz
test -f data/neuman/dataset/$seq/4d_humans/poses_optimized.npz
test -f data/neuman/dataset/$seq/4d_humans/smpl_optimized_aligned_scale.npz
test -d data/neuman/dataset/$seq/4d_humans/sam_segmentations
test -d data/neuman/dataset/$seq/images
test -d data/neuman/dataset/$seq/sparse
test -f data/SFU/0008/0008_ChaCha001_poses.npz

echo "Data check OK for $seq"

echo "===== IMPORT CHECK ====="
python - <<'PY'
import torch
import pytorch3d
import diff_gaussian_rasterization
from simple_knn._C import distCUDA2
import chumpy

print("torch:", torch.__version__)
print("cuda available:", torch.cuda.is_available())
print("torch cuda:", torch.version.cuda)
print("gpu:", torch.cuda.get_device_name(0) if torch.cuda.is_available() else None)
print("imports OK")
PY

echo "===== CREATE HARD-CODED OFFICIAL CONFIG FOR $seq ====="
mkdir -p cfg_files/generated_neuman_official
cfg="cfg_files/generated_neuman_official/hugs_human_scene_${seq}.yaml"

python - <<PY
from pathlib import Path

seq = "$seq"
src = Path("cfg_files/release/neuman/hugs_human_scene.yaml")
dst = Path("$cfg")

text = src.read_text()
lines = []
inside_dataset = False

for line in text.splitlines():
    stripped = line.strip()

    if stripped.startswith("exp_name:"):
        lines.append(f"exp_name: official_neuman_{seq}")
        continue

    if line.startswith("dataset:"):
        inside_dataset = True
        lines.append(line)
        continue

    if inside_dataset and stripped.startswith("seq:"):
        indent = line[:len(line) - len(line.lstrip())]
        lines.append(f"{indent}seq: {seq}")
        continue

    if inside_dataset and line and not line.startswith(" ") and not line.startswith("\t") and not line.startswith("#"):
        inside_dataset = False

    lines.append(line)

dst.write_text("\\n".join(lines) + "\\n")
print("Wrote", dst)
PY

echo "===== CONFIG CHECK ====="
grep -nE "exp_name:|dataset:|seq:|num_steps:|val_interval:|anim_interval:|mode:" "$cfg"

echo "===== START TRAINING ====="
echo "$MY_ENV/bin/python -u main.py --cfg_file $cfg"

$MY_ENV/bin/python -u main.py --cfg_file "$cfg"

echo "===== FINISHED $seq ====="
date
