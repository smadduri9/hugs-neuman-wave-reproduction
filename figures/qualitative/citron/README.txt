Sequence: citron
Alignment status: VERIFIED

Chosen validation render index: 001
Chosen source image index: 00007

ground_truth.png copied from:
data/neuman/dataset/citron/images/00007.png

full_reconstruction.png copied from:
output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/full_final_001.png

human_reconstruction.png copied from:
output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04/val/human_final_001.png

Run directory:
output/human_scene/neuman/citron/hugs_trimlp/official_neuman_citron/2026-05-17_12-24-04

Alignment explanation:
Render index was mapped to the source image index using hugs/datasets/neuman.py get_data_splits() and NeumanDataset.get_single_item(): validation render idx indexes self.val_split, and source image index is self.val_split[idx].

Note: HUGS validation full_* and human_* PNGs are saved by the trainer as side-by-side visualization grids containing ground truth and reconstruction panels. The separate ground_truth.png is copied from the NeuMan source image directory.
