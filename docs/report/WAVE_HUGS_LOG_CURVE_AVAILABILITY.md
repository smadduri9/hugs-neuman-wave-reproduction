# WAVE HUGS Log Curve Availability

Generated: 2026-05-31

## Scope

Inspected the verified run directories from `WAVE_HUGS_FINAL_VERIFICATION_REPORT.md` for:

- `train.log`
- JSON/CSV/TensorBoard-like files
- per-iteration or per-step values for loss, validation metrics, learning rate, and Gaussian counts

No training was run. `main.py` was not run. No Slurm submission was made.

## Overall Finding

Existing artifacts are sufficient to extract validation convergence curves for all six sequences. Each run has a `results_train.json` with 15 validation entries: `001000` through `014000`, plus `final`. The same validation metrics are also printed in `train.log`.

Existing artifacts are not sufficient to extract training-loss curves. I found no per-step or per-iteration runtime lines for total loss, RGB loss, LPIPS training loss, or learning-rate schedules. The logs only contain loss configuration weights and optimizer learning-rate initialization lines. Gaussian counts are only partially available as initialization values, not as per-step densification curves.

## Run Directories And Files Found

| Sequence | Verified run directory | Log/metric files found | TensorBoard/CSV found |
|---|---|---|---|
| `lab` | `output/human_scene/neuman/lab/hugs_trimlp/demo-dataset.seq=lab/2026-05-13_14-49-36` | `train.log`, `results_train.json` | none |
| `citron` | `output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04` | `train.log`, `results_train.json` | none |
| `seattle` | `output/human_scene/neuman/seattle/hugs_trimlp/official_neuman_seattle/2026-05-14_16-43-15` | `train.log`, `results_train.json` | none |
| `bike` | `output/human_scene/neuman/bike/hugs_trimlp/official_neuman_bike/2026-05-17_12-24-04` | `train.log`, `results_train.json` | none |
| `jogging` | `output/human_scene/neuman/jogging/hugs_trimlp/official_neuman_jogging/2026-05-14_16-43-37` | `train.log`, `results_train.json` | none |
| `parkinglot` | `output/human_scene/neuman/parkinglot/hugs_trimlp/official_neuman_parkinglot/2026-05-14_17-56-33` | `train.log`, `results_train.json` | none |

Note: the verified `lab` `train.log` contains appended demo-sweep output for later `demo-dataset.seq=*` experiments under the `lab` output tree. For the verified `lab` run, use `results_train.json` as the cleanest source, or restrict `train.log` parsing to the first run segment before `Running experiment 1 -- demo-dataset.seq=citron`.

## Metric Availability Matrix

| Data type | Available from existing artifacts? | Source | Notes |
|---|---:|---|---|
| Total training loss | no | none found | No runtime train-loss lines found. |
| RGB training loss | no | none found | No runtime RGB-loss lines found. |
| LPIPS training loss | no | none found | Validation LPIPS exists; training LPIPS loss does not. |
| PSNR validation curve | yes | `results_train.json`, `train.log` | Steps `001000`-`014000` plus `final`. |
| SSIM validation curve | yes | `results_train.json`, `train.log` | Steps `001000`-`014000` plus `final`. |
| LPIPS validation curve | yes | `results_train.json`, `train.log` | Steps `001000`-`014000` plus `final`. |
| Human PSNR/SSIM/LPIPS validation curve | yes | `results_train.json`, `train.log` | Same 15 validation points. |
| Learning rate curve | no | none found | Initial optimizer parameter LRs are logged; schedule values are not. |
| Initial learning rates | yes | `train.log` | Static setup lines only. |
| Number of Gaussians over training | no | none found | Initial human/scene counts are logged; no per-step counts found. |
| Initial Gaussian/point counts | partial | `train.log` | Human `xyz` starts at `110210`; scene points vary by sequence. |

## Per-sequence Examples

### `lab`

Files found:

- `train.log`
- `results_train.json`

Validation metrics are extractable from `results_train.json`:

```text
"001000": {"hugs_lpips": 0.21842175275087358, "hugs_psnr": 23.110084533691406, "hugs_ssim": 0.8069838047027589, ...}
"final": {"hugs_lpips": 0.07180080935359001, "hugs_psnr": 26.154388427734375, "hugs_ssim": 0.9146875083446503, ...}
```

Example `train.log` validation lines from the verified run segment:

```text
2026-05-13 14:57:07.711 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_LPIPS: 0.2184
2026-05-13 14:57:07.712 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_PSNR: 23.1101
2026-05-13 14:57:07.713 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_SSIM: 0.8070
```

Learning-rate/Gaussian initialization examples:

```text
Parameter: xyz, lr: 0.00032
HUGS TRIMLP:
xyz: torch.Size([110210, 3])
Number of scene points at initialisation: 9013
```

Curve availability: validation curves yes; training loss, LR schedule, and Gaussian-count curves no.

### `citron`

Files found:

- `train.log`
- `results_train.json`

Example metric lines:

```text
2026-05-17 12:31:15.424 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_LPIPS: 0.2601
2026-05-17 12:31:15.425 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_PSNR: 22.2094
2026-05-17 12:31:15.425 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_SSIM: 0.7701
2026-05-17 13:35:09.956 | INFO | hugs.trainer.gs_trainer:validate:534 - final - HUGS_LPIPS: 0.0949
2026-05-17 13:35:09.956 | INFO | hugs.trainer.gs_trainer:validate:534 - final - HUGS_PSNR: 25.4330
2026-05-17 13:35:09.957 | INFO | hugs.trainer.gs_trainer:validate:534 - final - HUGS_SSIM: 0.8555
```

Initialization examples:

```text
Parameter: xyz, lr: 0.00032
HUGS TRIMLP:
xyz: torch.Size([110210, 3])
Number of scene points at initialisation: 20773
```

Curve availability: validation curves yes; training loss, LR schedule, and Gaussian-count curves no.

### `seattle`

Files found:

- `train.log`
- `results_train.json`

Example metric lines:

```text
2026-05-14 16:50:35.636 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_LPIPS: 0.3222
2026-05-14 16:50:35.637 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_PSNR: 21.8878
2026-05-14 16:50:35.638 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_SSIM: 0.6901
```

Final metrics are present in `results_train.json`:

```text
"final": {"hugs_lpips": 0.1053..., "hugs_psnr": 26.0599..., "hugs_ssim": 0.8421..., ...}
```

Initialization examples:

```text
Parameter: xyz, lr: 0.00032
HUGS TRIMLP:
xyz: torch.Size([110210, 3])
Number of scene points at initialisation: 19495
```

Curve availability: validation curves yes; training loss, LR schedule, and Gaussian-count curves no.

### `bike`

Files found:

- `train.log`
- `results_train.json`

Example metric lines:

```text
2026-05-17 12:31:32.228 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_LPIPS: 0.3588
2026-05-17 12:31:32.229 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_PSNR: 21.9592
2026-05-17 12:31:32.230 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_SSIM: 0.6685
2026-05-17 13:34:29.091 | INFO | hugs.trainer.gs_trainer:validate:534 - final - HUGS_LPIPS: 0.1038
2026-05-17 13:34:29.092 | INFO | hugs.trainer.gs_trainer:validate:534 - final - HUGS_PSNR: 25.7229
2026-05-17 13:34:29.092 | INFO | hugs.trainer.gs_trainer:validate:534 - final - HUGS_SSIM: 0.8408
```

Initialization examples:

```text
Parameter: xyz, lr: 0.00032
HUGS TRIMLP:
xyz: torch.Size([110210, 3])
Number of scene points at initialisation: 33742
```

Curve availability: validation curves yes; training loss, LR schedule, and Gaussian-count curves no.

### `jogging`

Files found:

- `train.log`
- `results_train.json`

Example metric lines:

```text
2026-05-14 16:51:15.356 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_LPIPS: 0.3995
2026-05-14 16:51:15.357 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_PSNR: 21.0986
2026-05-14 16:51:15.357 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_SSIM: 0.6024
```

Final metrics are present in `results_train.json`:

```text
"final": {"hugs_lpips": 0.1927..., "hugs_psnr": 23.7213..., "hugs_ssim": 0.7577..., ...}
```

Initialization examples:

```text
Parameter: xyz, lr: 0.00032
HUGS TRIMLP:
xyz: torch.Size([110210, 3])
Number of scene points at initialisation: 68229
```

Curve availability: validation curves yes; training loss, LR schedule, and Gaussian-count curves no.

### `parkinglot`

Files found:

- `train.log`
- `results_train.json`

Example metric lines:

```text
2026-05-14 18:03:42.383 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_LPIPS: 0.3130
2026-05-14 18:03:42.384 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_PSNR: 24.8830
2026-05-14 18:03:42.385 | INFO | hugs.trainer.gs_trainer:validate:534 - 001000 - HUGS_SSIM: 0.7416
```

Final metrics are present in `results_train.json`:

```text
"final": {"hugs_lpips": 0.1445..., "hugs_psnr": 26.7305..., "hugs_ssim": 0.8329..., ...}
```

Initialization examples:

```text
Parameter: xyz, lr: 0.00032
HUGS TRIMLP:
xyz: torch.Size([110210, 3])
Number of scene points at initialisation: 16999
```

Curve availability: validation curves yes; training loss, LR schedule, and Gaussian-count curves no.

## Recommended CSV Files To Create

The existing artifacts support these CSV exports without rerunning training:

1. `wave_hugs_validation_curves.csv`
   - One row per sequence and validation step.
   - Columns: `sequence`, `step`, `hugs_lpips`, `hugs_psnr`, `hugs_ssim`, `hugs_human_lpips`, `hugs_human_psnr`, `hugs_human_ssim`, `source_run_dir`.
   - Source: `results_train.json`.

2. `wave_hugs_final_metrics.csv`
   - One row per sequence.
   - Columns: `sequence`, final validation metrics, `source_run_dir`.
   - Source: `results_train.json` `final` entry.

3. `wave_hugs_log_initialization.csv`
   - One row per sequence.
   - Columns: `sequence`, `human_initial_xyz`, `scene_initial_points`, initial optimizer LR fields where useful, `source_train_log`.
   - Source: `train.log`.

4. `wave_hugs_curve_availability.csv`
   - One row per sequence and data family.
   - Columns: `sequence`, `data_family`, `available`, `source`, `notes`.
   - Useful to document that validation curves exist while training-loss/LR/Gaussian-count curves do not.

Do not create CSVs for total loss, RGB loss, LPIPS training loss, learning-rate curves, or Gaussian-count curves from these artifacts, because those values were not logged per iteration.

## Smallest Rerun Needed If Missing Curves Are Required

No rerun is needed for validation PSNR/SSIM/LPIPS curves. They can be extracted now from `results_train.json` for all six verified runs.

If training-loss curves, learning-rate curves, or Gaussian-count curves are required, the current artifacts cannot reconstruct them after the fact. The smallest useful rerun would be a logging-instrumented training rerun for the desired sequences, with CSV/TensorBoard logging enabled during training for:

- `step`
- total loss
- RGB loss
- LPIPS training loss
- validation PSNR/SSIM/LPIPS at validation intervals
- optimizer learning rates at each logged step or interval
- human and scene Gaussian counts after densification/pruning events

For a future rerun, write these values directly to a CSV or TensorBoard event file at the existing `progress_save_interval`/validation interval. A final-checkpoint-only evaluation or post-hoc parsing of current checkpoints would not recover historical training losses or LR/Gaussian-count trajectories.
