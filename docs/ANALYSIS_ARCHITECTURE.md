# Analysis Architecture

The project is organized into four analytical layers.

## 1. Clinical harmonization

Clinical metadata are mapped to stable analysis fields:

- disease status
- race
- age
- sex
- histology
- specimen modality

Medullary thyroid carcinoma should be excluded consistently from final non-medullary analyses.

## 2. RNA analysis

Salmon-derived gene counts are filtered and modeled with DESeq2.

Primary endpoint:

```text
AWD versus NED
```

Major downstream layers include:

- VST / PCA
- differential expression
- race-adjusted sensitivity
- thyroid-relevant gene programs
- inflammasome gene and composite-score analysis

## 3. Somatic DNA analysis

Funcotator/MAF-derived somatic calls are reconciled with curated driver information.

The resulting patient-level representation includes:

- primary driver genes
- BRAF V600E
- RAS hotspots
- canonical MAPK molecular groups
- TERT promoter alterations
- pathway-level mutation features

## 4. Integration and validation

Matched DNA-RNA integration is staged after the mutation and RNA layers are stable.

CNV, fusion, thyroiditis, and TCGA-THCA analyses remain future layers and are explicitly separated from completed results.
