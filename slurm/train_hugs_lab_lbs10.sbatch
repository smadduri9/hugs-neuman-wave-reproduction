#!/bin/bash
#SBATCH --job-name=hugs_lab_lbs10
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1
#SBATCH --cpus-per-task=4
#SBATCH --mem=32G
#SBATCH --time=08:00:00
#SBATCH --output=hugs_lab_lbs10_%j.out
#SBATCH --error=hugs_lab_lbs10_%j.err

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

cd /WAVE/projects/vipteam/smadduri/ml-hugs

$MY_ENV/bin/python -u main.py \
  --cfg_file cfg_files/release/neuman/hugs_human_scene.yaml \
  dataset.seq=lab \
  human.loss.lbs_w=10.0
