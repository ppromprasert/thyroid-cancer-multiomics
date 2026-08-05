# Technical Methods — Thyroid Cancer Multi-Omics

## 1. Cohort construction
The real project harmonizes molecular assay identifiers with clinical disease status, demographic variables and histology. The primary RNA disease-status analysis is defined in the non-medullary cohort. Analyses that use broader exploratory DNA cohorts are labeled separately and must be rerun on the harmonized confirmatory population before final inference.

## 2. RNA-seq
Gene-level Salmon counts are modeled with DESeq2. The primary design is `~ disease_status` with NED as the reference. A race-adjusted sensitivity model uses `~ race_group + disease_status`.

Low-count genes are removed before model fitting. DESeq2's negative-binomial GLM and empirical dispersion shrinkage are used for inference. Benjamini–Hochberg adjusted P values define FDR.

Variance-stabilizing transformation is used for PCA and program-level visualization; transformed values are not substituted for raw counts in the DESeq2 model.

## 3. Program scores
Prespecified programs are defined before group testing. Expression is standardized within gene and averaged across detected genes for each sample. Program-score tests are interpreted separately from gene-level DE.

## 4. Inflammasome
Two inferential layers are retained:
- gene-level AWD/NED tests with panel-wide BH correction;
- a composite z-score modeled with disease status plus race, age, sex and histology.

This prevents a nominal individual-gene result from being conflated with evidence for the pathway as a whole.

## 5. Somatic DNA
Somatic records from provisional and curated sources are harmonized using standardized variant keys. A conservative primary driver rule is applied before constructing patient-level binary driver matrices.

The portfolio implementation defines an analysis-ready driver as either curated or a canonical hotspot. This is a demonstration rule modeled after the real reconciliation logic; clinical pathogenicity/actionability is not inferred from this label.

## 6. MAPK grouping
Mutually interpretable canonical groups:
1. BRAF V600E;
2. RAS hotspot (`NRAS`, `HRAS`, `KRAS`);
3. other/no canonical MAPK hotspot.

BRAF V600E is prioritized before RAS in the synthetic implementation if both occur.

## 7. Association testing
Gene prevalence by demographic group can be evaluated with Fisher exact tests followed by BH-FDR. Candidate findings can be evaluated with covariate-adjusted logistic regression including age, sex and histology.

## 8. DNA–RNA integration
Only samples with both modalities are used. Integration is performed at the sample level and asks whether canonical driver state associates with expression of genes/programs, rather than naively concatenating all features.

## 9. Not yet represented as completed analyses
CNV-inclusive pathway models, actionable-fusion analyses, verified autoimmune-thyroiditis grouping, environmental-stress mutational signatures and TCGA-THCA validation remain extensions until appropriate inputs and validation are complete.
