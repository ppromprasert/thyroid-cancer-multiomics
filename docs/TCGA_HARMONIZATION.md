# CARIS–TCGA Harmonization Strategy

## DNA
Restrict both cohorts to a shared gene intersection and harmonize functional filters/driver definitions. Include cohort/platform in comparative models.

## RNA
Before combining cohorts, evaluate:
- PCA
- library size
- detected genes
- cohort-associated variance

For raw counts, count-aware methods such as ComBat-seq may be considered. `removeBatchEffect()` is suitable for visualization but is not a substitute for a count-based statistical model.

## Current status
TCGA-THCA validation is staged, not presented as completed.
