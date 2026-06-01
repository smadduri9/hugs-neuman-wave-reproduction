# Thesis Required Points Plan

Generated: 2026-05-31

## 1. One-paragraph thesis story

This thesis deliverable can be framed around 3D Gaussian Splatting as the core rendering method and HUGS as the specific human-scene reconstruction system built on that family of ideas. The application is reconstructing a dynamic human together with the surrounding scene from NeuMan sequences. The experiment reproduced the HUGS NeuMan human-scene baseline on WAVE for six sequences: `lab`, `citron`, `seattle`, `bike`, `jogging`, and `parkinglot`. The deliverable should explain how learned 3D Gaussians are projected to image space, how opacity/alpha controls visibility and blending during differentiable rendering, and how the resulting reconstructions compare against held-out ground-truth images using PSNR, SSIM, and LPIPS metrics.

## 2. Mapping to professor requirements

### Requirement 1: Explain the rendering process, alpha learning, and the relation among the 3D Gaussian, projected covariance, and alpha-compositing equations.

Artifact/figure/table to satisfy it:

- A 3DGS/HUGS rendering pipeline diagram showing 3D Gaussian parameters, camera projection, 2D projected covariance, rasterization, and final pixel colors.
- An alpha-compositing diagram showing front-to-back blending, transmittance, per-Gaussian alpha, and accumulated color.
- An alpha learning/training loop diagram showing that Gaussian position, covariance/scale/rotation, color/appearance, and opacity are optimized by image reconstruction losses.

CSV/output support:

- `wave_hugs_artifact_index.csv` documents that the verified runs contain final checkpoints, splat `.ply` files, validation renders, and metrics.
- `wave_hugs_dataset_sequence_summary.csv` documents the NeuMan sequence inputs that support the explanation of the reconstruction setting.

What still needs to be made visually:

- Draw the equations and pipeline diagrams. The current CSVs provide experiment support, not the theory diagrams themselves.
- Use HUGS as the application/system and explain original 3DGS as the rendering foundation.

### Requirement 2: Pick an application, run code, display reconstruction and ground truth, observe differences, and compute distortion/perceptual metrics.

Artifact/figure/table to satisfy it:

- Application: NeuMan human + scene reconstruction with HUGS.
- A reconstruction-vs-ground-truth visual panel for each selected sequence or a representative subset.
- Final metrics table or bar chart using PSNR, SSIM, and LPIPS.
- Validation metric curves across steps `001000` through `014000` plus `final`.
- Human-vs-full metric gap chart to discuss where human-region reconstruction is harder than full-frame reconstruction.

CSV/output support:

- `wave_hugs_final_metrics.csv` supports the final metrics table and bar charts.
- `wave_hugs_validation_curves.csv` supports convergence-style validation curves. The `final` row uses `step_numeric=15000`, representing the nominal final training/evaluation endpoint after the `014998` checkpoint and final validation.
- `wave_hugs_metric_gaps.csv` supports the human-vs-full metric gap chart and discussion.
- `wave_hugs_artifact_index.csv` identifies validation MP4s and rendered PNG counts for visual panels.

What still needs to be made visually:

- Select representative validation frames from each run's `val/` folder.
- Pair rendered reconstruction frames with ground-truth frames from the corresponding NeuMan input sequence. Verify filename/frame alignment before presenting the panel.
- Plot the CSVs into the final figures.

### Requirement 3: Provide the code link and describe the dataset.

Artifact/figure/table to satisfy it:

- A short code/dataset slide or thesis subsection with the HUGS code link, WAVE run context, and NeuMan dataset description.
- A dataset sequence summary table listing the six sequences and available input types.

CSV/output support:

- `wave_hugs_dataset_sequence_summary.csv` supports the dataset table using actual filesystem counts from `data/neuman/dataset`.
- `wave_hugs_artifact_index.csv` supports the code-run artifact summary and shows which outputs were produced.

What still needs to be made visually:

- Add the official HUGS repository link and this local project path/code provenance in the written thesis section.
- Add a concise NeuMan dataset description: real human videos with scene context, camera reconstruction/sparse geometry, masks/segmentations, human-pose related preprocessing, and validation renders used for quantitative comparison.

## 3. Planned figures

- 3DGS/HUGS rendering pipeline diagram.
- Alpha compositing diagram.
- Alpha learning/training loop diagram.
- Final metrics bar charts for PSNR, SSIM, and LPIPS from `wave_hugs_final_metrics.csv`.
- Validation PSNR/SSIM/LPIPS curves from `wave_hugs_validation_curves.csv`.
- Human-vs-full metric gap chart from `wave_hugs_metric_gaps.csv`.
- Reconstruction vs ground-truth visual panel using validation frames and corresponding NeuMan source images.

## 4. What NOT to claim

- Do not claim training-loss curves are available. The verified logs provide validation metric curves, but no per-step total/RGB/LPIPS training-loss curve was found.
- Do not claim an ablation was done. These outputs are baseline HUGS NeuMan human-scene runs, not an ablation study.
- Do not claim exact paper reproduction unless configs, dataset preprocessing, and train/validation splits are verified against the paper's released setup.
- Do not confuse HUGS with original 3DGS. Explain HUGS as a human-scene reconstruction system/application that uses and extends 3D Gaussian Splatting ideas.
- Do not fabricate missing metrics or artifacts. Use `NA` or `MISSING` from the generated CSVs when something is absent.

## 5. Next recommended step

Plot the generated CSVs first, then create visual reconstruction-vs-ground-truth panels from validation frames and aligned NeuMan input images. After those experiment figures are assembled, write the theory explanation connecting 3D Gaussian parameters, projected covariance, alpha learning, and alpha compositing to the observed reconstruction metrics.
