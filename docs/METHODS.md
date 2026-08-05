# Technical Methods

## Clinical harmonization
- Molecular and clinical identifiers reconciled across input tables.
- Histology normalized into analysis-ready categories.
- Medullary cancers excluded from the primary non-medullary AWD-versus-NED RNA analysis.
- Full exploratory cohorts are distinguished from prespecified confirmatory subsets.

## RNA-seq

```text
Salmon gene counts
  ↓
sample-ID reconciliation
  ↓
non-medullary AWD/NED cohort
  ↓
count filtering
  ↓
DESeq2
  ├─ size-factor normalization
  ├─ negative-binomial modeling
  └─ BH-FDR
  ↓
VST
  ├─ PCA / global structure
  └─ program-level visualization
```

PCA is used for QC/global structure, not as a disease classifier.

The primary disease-status comparison is AWD versus NED. A race-adjusted sensitivity model assesses robustness to demographic imbalance.

## Prespecified biological programs
- mitochondrial metabolism
- oxidative stress / ferroptosis
- MAPK signaling
- PI3K–AKT signaling
- thyroid differentiation / iodine metabolism
- EMT / invasion
- inflammation / interferon response

Program-level scores and individual-gene differential-expression tests are interpreted separately.

## Inflammasome analysis
Candidate genes include `CASP4`, `PYCARD`, `CASP5`, `GSDMD`, `NLRP3`, and `CASP1`.

The workflow separates:
1. unadjusted gene-level group tests;
2. panel-wide BH-FDR;
3. adjusted composite-score models with demographic/histology covariates.

## Somatic DNA
The DNA workflow distinguishes:
- raw somatic calls;
- provisional support;
- curated driver support;
- canonical hotspot events;
- analysis-ready patient-level driver events.

Canonical MAPK groups include `BRAF V600E`, `RAS hotspot`, and other/no canonical MAPK hotspot.

## DNA–RNA integration
Matched DNA/RNA samples are used for alteration-specific transcriptional comparisons and pathway interpretation.

## Analytical principle
A called variant is not automatically an analysis-ready driver. Evidence class, hotspot status, functional relevance, and curated support are reconciled before patient-level driver summaries are constructed.
