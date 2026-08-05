# Analysis Decision Log

| Decision | Rationale |
|---|---|
| Exclude medullary cancers from primary RNA status analysis | Medullary thyroid cancer is biologically distinct from follicular-cell-derived thyroid carcinomas |
| Use raw counts for DESeq2 and VST only for structure/visualization | Maintains correct count-model inference |
| Separate primary and race-adjusted RNA models | Tests robustness to demographic imbalance without replacing the primary model |
| Reconcile provisional and curated somatic calls | Prevents treating all raw calls as equivalent driver evidence |
| Collapse to patient-level driver presence | Avoids inflating prevalence from multiple variants in the same gene |
| Use canonical BRAF/RAS MAPK groups | Reduces sparsity and reflects thyroid oncogenic architecture |
| Apply BH-FDR to gene/panel screens | Controls multiplicity |
| Keep CNV/fusion conclusions incomplete | Inputs/analyses were not finalized at the same stage as mutation analysis |
| Avoid naive CARIS–TCGA batch correction | Platform differences should be addressed after feature/covariate harmonization and with platform-aware modeling |
