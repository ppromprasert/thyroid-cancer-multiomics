# Analysis Architecture

This repository represents a multi-layer precision-oncology analysis rather than a single DNA or RNA workflow.

## Clinical layer
The primary endpoint is current disease status, harmonized to NED versus AWD. Clinical stratifiers include race/population group, age (continuous and prespecified categories), sex, histology, and autoimmune-thyroiditis evidence when available. Medullary thyroid cancers are excluded.

## RNA layer
Salmon-derived gene counts are aligned to clinical metadata, low-count genes are filtered, DESeq2 models AWD versus NED with age and sex adjustment, VST is used for exploratory structure/visualization, and pathway activity is evaluated with FGSEA plus sample-level program scoring.

## DNA layer
Funcotator/MAF-derived somatic calls are reconciled into analysis-ready drivers, collapsed to patient-level alteration matrices, grouped into biologically interpretable signaling pathways, and evaluated by disease status and demographics using exact tests when counts are sparse.

## Immune / inflammatory layer
A prespecified inflammasome panel is evaluated both gene-by-gene and as a composite score. Thyroiditis evidence is constructed conservatively from pathology and/or antibody evidence. Optional immune deconvolution can be integrated with disease status and clinical covariates.

## Integration layer
The intended multi-omics endpoint is to relate BRAF/RAS/PI3K and broader DNA pathway states to MAPK, stress, inflammation, thyroid-differentiation, metabolic, and immune transcriptional programs. CNV, fusion, and TCGA harmonization are staged separately and are not mislabeled as completed.
