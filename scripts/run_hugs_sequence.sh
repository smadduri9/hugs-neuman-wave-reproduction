#!/usr/bin/env bash
set -euo pipefail

SEQUENCE=${1:-${SEQUENCE:-}}
PROJECT_ROOT=${PROJECT_ROOT:-/WAVE/projects/vipteam/smadduri/ml-hugs}
DATASET_ROOT=${DATASET_ROOT:-$PROJECT_ROOT/data/neuman/dataset}
OUTPUT_ROOT=${OUTPUT_ROOT:-$PROJECT_ROOT/output/human_scene/neuman}
CONDA_ENV_NAME=${CONDA_ENV_NAME:-hugs_fix}
CONDA_ENV_PATH=${CONDA_ENV_PATH:-/WAVE/users2/unix/smadduri/.conda/envs/$CONDA_ENV_NAME}
CFG_FILE=${CFG_FILE:-cfg_files/release/neuman/hugs_human_scene.yaml}
EXP_NAME=${EXP_NAME:-official_neuman_${SEQUENCE}}
PYTHON_BIN=${PYTHON_BIN:-$CONDA_ENV_PATH/bin/python}

if [[ -z "$SEQUENCE" ]]; then
  echo "Usage: $0 <sequence>" >&2
  exit 2
fi

case "$SEQUENCE" in
  lab|citron|seattle|bike|jogging|parkinglot) ;;
  *) echo "Unknown sequence: $SEQUENCE" >&2; exit 2 ;;
esac

cd "$PROJECT_ROOT"

echo "Project root: $PROJECT_ROOT"
echo "Dataset root: $DATASET_ROOT"
echo "Output root: $OUTPUT_ROOT"
echo "Sequence: $SEQUENCE"
echo "Python: $PYTHON_BIN"
echo "Config: $CFG_FILE"

required=(
  "$DATASET_ROOT/$SEQUENCE/images"
  "$DATASET_ROOT/$SEQUENCE/4d_humans"
  "$DATASET_ROOT/$SEQUENCE/4d_humans/poses.npz"
  "$DATASET_ROOT/$SEQUENCE/4d_humans/poses_optimized.npz"
  "$DATASET_ROOT/$SEQUENCE/4d_humans/smpl_optimized_aligned_scale.npz"
  "$DATASET_ROOT/$SEQUENCE/4d_humans/sam_segmentations"
  "$DATASET_ROOT/$SEQUENCE/sparse"
)

for path in "${required[@]}"; do
  if [[ ! -e "$path" ]]; then
    echo "Missing required dataset artifact: $path" >&2
    exit 1
  fi
done

if [[ ! -x "$PYTHON_BIN" ]]; then
  echo "Python executable not found or not executable: $PYTHON_BIN" >&2
  echo "Activate the HUGS conda environment first or set PYTHON_BIN." >&2
  exit 1
fi

echo "Launching HUGS for $SEQUENCE"
echo "$PYTHON_BIN -u main.py --cfg_file $CFG_FILE dataset.seq=$SEQUENCE exp_name=$EXP_NAME"
"$PYTHON_BIN" -u main.py --cfg_file "$CFG_FILE" dataset.seq="$SEQUENCE" exp_name="$EXP_NAME"

echo "Expected output location: $OUTPUT_ROOT/$SEQUENCE/hugs_trimlp/$EXP_NAME"
