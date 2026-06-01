#!/bin/bash
#SBATCH --job-name=hugs_lbs0_night
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1
#SBATCH --cpus-per-task=4
#SBATCH --mem=32G
#SBATCH --time=08:00:00
#SBATCH --output=overnight_hugs_lbs0_%j.out
#SBATCH --error=overnight_hugs_lbs0_%j.err

module purge
module load CUDA/12.2.1
module load Anaconda3/2024.02-1
source /WAVE/apps/el8/packages/Anaconda3/2024.02-1/app/etc/profile.d/conda.sh

export MY_ENV=/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix
conda activate $MY_ENV

export CUDA_HOME=/WAVE/apps/el8/packages/CUDA/12.2.1/app
export PATH=$MY_ENV/bin:$CUDA_HOME/bin:$PATH
export LD_LIBRARY_PATH=$CUDA_HOME/lib64:$LD_LIBRARY_PATH
export PYTHONNOUSERSITE=1
unset LD_PRELOAD

export MAX_JOBS=4
export TORCH_CUDA_ARCH_LIST="7.0"

# Helps with the V100 CUDA OOM / fragmentation issue seen earlier
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True

cd /WAVE/projects/vipteam/smadduri/ml-hugs

echo "===== START $(date) ====="
echo "HOST: $(hostname)"
echo "CUDA_VISIBLE_DEVICES=$CUDA_VISIBLE_DEVICES"

$MY_ENV/bin/python - <<'PY'
import torch, numpy as np, chumpy
print("torch:", torch.__version__)
print("cuda available:", torch.cuda.is_available())
print("torch cuda:", torch.version.cuda)
print("gpu:", torch.cuda.get_device_name(0) if torch.cuda.is_available() else "NO GPU")
print("numpy:", np.__version__)
print("preflight ok")
PY

$MY_ENV/bin/python -u main.py \
  --cfg_file cfg_files/release/neuman/hugs_human_scene.yaml \
  dataset.seq=lab \
  human.loss.lbs_w=0.0 \
  human.loss.num_patches=1 \
  human.loss.patch_size=64

EXIT_CODE=$?
echo "===== END $(date), EXIT_CODE=$EXIT_CODE ====="
exit $EXIT_CODE
