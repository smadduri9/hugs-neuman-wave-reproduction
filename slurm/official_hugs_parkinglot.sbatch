#!/bin/bash
#SBATCH --job-name=hugs_parkinglot
#SBATCH --partition=gpu
#SBATCH --gres=gpu:1
#SBATCH --constraint=v100
#SBATCH --cpus-per-task=8
#SBATCH --mem=96G
#SBATCH --time=08:00:00
#SBATCH --output=official_hugs_parkinglot_%j.out
#SBATCH --error=official_hugs_parkinglot_%j.err

set -euo pipefail

REPO_ROOT=${REPO_ROOT:-/WAVE/projects/vipteam/smadduri/ml-hugs}
SEQUENCE=parkinglot
cd "$REPO_ROOT"

module purge
module load CUDA/12.2.1
module load Anaconda3/2024.02-1
source /WAVE/apps/el8/packages/Anaconda3/2024.02-1/app/etc/profile.d/conda.sh

export CONDA_ENV=${CONDA_ENV:-/WAVE/users2/unix/smadduri/.conda/envs/hugs_fix}
conda activate "$CONDA_ENV"

export CUDA_HOME=${CUDA_HOME:-/WAVE/apps/el8/packages/CUDA/12.2.1/app}
export PATH="$CONDA_ENV/bin:$CUDA_HOME/bin:$PATH"
export LD_LIBRARY_PATH="$CUDA_HOME/lib64:${LD_LIBRARY_PATH:-}"
export PYTHONNOUSERSITE=1
export MAX_JOBS=${MAX_JOBS:-4}
export TORCH_CUDA_ARCH_LIST=${TORCH_CUDA_ARCH_LIST:-7.0}
export PYTORCH_CUDA_ALLOC_CONF=${PYTORCH_CUDA_ALLOC_CONF:-expandable_segments:True}
unset LD_PRELOAD

bash "/WAVE/projects/vipteam/smadduri/hugs-neuman-wave-reproduction/scripts/run_hugs_sequence.sh" "$SEQUENCE"
