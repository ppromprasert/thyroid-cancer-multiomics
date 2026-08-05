# RNA QC and Differential Expression

## Input
Salmon gene-count estimates are aligned to the final clinical cohort. Counts are validated to be non-negative and non-missing. Because Salmon estimated counts may contain decimals, values are rounded only after validation for DESeq2.

## Gene filtering
The source workflow applies:
- minimum total count = 10
- minimum number of expressed samples = 3

## Design
```r
dds <- DESeqDataSetFromMatrix(
  countData = counts_filtered,
  colData = metadata,
  design = ~ age_at_biopsy + sex + disease_group
)
```

The design matrix is checked for full rank before fitting.

## Effect estimates
AWD versus NED results include:
- unshrunk DESeq2 estimates
- LFC shrinkage (apeglm when available; otherwise DESeq2 normal shrinkage)
- BH-adjusted P values
- FDR-significant set
- strong-effect set with `|log2FC| >= 1`
- genes higher in AWD
- genes higher in NED

## Global expression structure
Normalized counts and VST expression are exported. PCA coordinates are retained for evaluation of disease status, clinical covariates, outliers, and potential cohort structure.
