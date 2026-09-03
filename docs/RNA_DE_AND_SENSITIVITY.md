# RNA Differential Expression and Sensitivity Analysis

## Primary AWD versus NED model

DESeq2 was used for count-based modeling.

Results:

- 24,364 genes tested
- 354 genes at FDR < 0.05
- 110 genes higher in AWD with |log2FC| >= 1
- 41 genes higher in NED with |log2FC| >= 1

Leading AWD-associated genes include IL1A, GJB2, GJB6, SLC2A1, LAMA3, KRT15, PKP1, DSC3, and IL1B.

## Race-adjusted sensitivity

The sensitivity model was restricted to 107 samples with reported race.

- 230 genes remained FDR-significant.

This supports persistence of a broad AWD-associated transcriptional signal after adjustment for race, while not eliminating the need for additional age, sex, and histology sensitivity modeling.

## Interpretation boundary

The analysis identifies disease-status-associated expression rather than a validated classifier.

Individual-gene ROC or biomarker performance should remain descriptive until externally validated.
