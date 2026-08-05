# Analysis Decision Log

| Decision | Rationale |
|---|---|
| Exclude medullary thyroid cancer | Distinct biology from differentiated/non-medullary thyroid cancers |
| Use NED as disease-status reference | Clinically interpretable AWD-vs-NED contrast |
| Adjust primary RNA model for age and sex | Reduce confounding in disease-status expression analysis |
| Maintain race-adjusted sensitivity separately | Distinguishes primary source design from demographic sensitivity |
| Use VST for PCA/visualization | Stabilizes mean-variance relationship for exploratory structure |
| Use preranked FGSEA | Preserves continuous genome-wide DE evidence |
| Use pathway/program scores | Captures coordinated biology missed by single-gene analysis |
| Use exact tests for sparse drivers | Rare events violate assumptions of large-sample tests |
| Collapse canonical MAPK groups | Improves interpretability and mitigates sparse single-gene counts |
| Do not call driver count TMB | Callable territory is required for mutations/Mb |
| Treat biomarker ROC as descriptive | Requires external/internal validation before clinical claims |
| Label CNV/fusion/TCGA work as staged | Prevents overstatement of unfinished integration layers |
