# Case Study 1 — Thyroid Cancer Multi-Omics

## Scientific objective
Integrate somatic DNA and RNA-seq data with clinical annotations to characterize molecular drivers and transcriptional programs associated with disease status in thyroid cancer.

## Performed analytical architecture

```text
clinical metadata
  ├─ disease status
  ├─ race / age / sex
  └─ histology harmonization + medullary exclusion
          │
          ├──────── RNA-seq ────────┐
          │ Salmon counts           │
          │ filtering               │
          │ DESeq2 / VST            │
          │ PCA                      │
          │ AWD vs NED DE            │
          │ pathway/program analysis │
          │ inflammasome analysis    │
          │                          │
          └──────── DNA ─────────────┤
            somatic QC               │
            curated/provisional      │
            driver reconciliation    │
            patient-level drivers    │
            MAPK grouping            │
            pathway comparisons      │
                                     ▼
                            DNA–RNA integration
```

### RNA cohort construction
The analysis reconciled RNA sample identifiers with clinical metadata, refined histology, excluded medullary cancers for the primary non-medullary comparison, and constructed an AWD-versus-NED cohort. Count-based differential expression was performed with DESeq2; VST/PCA was used for global structure/QC rather than as a disease classifier.

### Disease-status transcriptomics
The final project output reports 24,364 genes tested and 354 genes at FDR < 0.05 in the primary AWD-versus-NED analysis. Leading AWD-associated signals included IL1A, GJB2, GJB6, SLC2A1, LAMA3, KRT15, PKP1, DSC3 and IL1B. A race-adjusted sensitivity analysis retained a broad signal, demonstrating the importance of demographic-confounding assessment.

### Prespecified transcriptional programs
Programs included mitochondrial metabolism, oxidative stress/ferroptosis, MAPK, PI3K/AKT, thyroid differentiation/iodine metabolism, EMT/invasion, and inflammation/interferon response. Program-level group comparisons were treated separately from individual-gene DE.

### Inflammasome analysis
Candidate genes included CASP4, PYCARD, CASP5, GSDMD, NLRP3 and CASP1. The workflow distinguishes nominal gene-level signals from panel-wide BH-FDR results and from adjusted composite-score models.

### Somatic DNA
The DNA workflow included variant-level QC, reconciliation of provisional and curated support, construction of analysis-ready patient-level driver events, canonical MAPK grouping, and downstream demographic/outcome comparisons. BRAF V600E and RAS-hotspot architecture were treated as biologically distinct molecular groups rather than simply counting all variants.

## Critical bioinformatics decisions
1. **Cohort definition precedes inference.** Histology and disease-status harmonization materially change the analysis-ready population.
2. **Variant presence is not equivalent to a driver call.** Raw/provisional calls, curated drivers and hotspot events require explicit reconciliation.
3. **PCA is a structure/QC tool.** Separation in PCA space is not itself evidence of a clinically useful classifier.
4. **Gene-level and pathway-level tests answer different questions.**
5. **Adjusted sensitivity models matter** when disease status and demographic variables may be imbalanced.

## Work still requiring validation / extension
- verified autoimmune-thyroiditis/antibody annotation for the intended autoimmune comparison;
- finalized CNV and fusion integration;
- unified multivariable models including age, sex and prespecified histology grouping;
- external/platform-aware comparison with TCGA-THCA.

## Portfolio privacy note
No CARIS records, patient identifiers, proprietary assay outputs, internal paths, or patient-level results are included in this repository.
