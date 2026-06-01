#!/usr/bin/env bash
set -euo pipefail

SEQUENCES=(lab citron seattle bike jogging parkinglot)
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
MODE=${1:-run}

if [[ "$MODE" == "submit" ]]; then
  for seq in "${SEQUENCES[@]}"; do
    sbatch "$SCRIPT_DIR/../slurm/official_hugs_${seq}.sbatch"
  done
else
  for seq in "${SEQUENCES[@]}"; do
    "$SCRIPT_DIR/run_hugs_sequence.sh" "$seq"
  done
fi
