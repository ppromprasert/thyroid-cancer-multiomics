# Thyroid Cancer Multi-Omics Analysis

**Translational bioinformatics framework integrating somatic genomics, RNA-seq, clinical phenotype, oncogenic driver architecture, transcriptional programs, and inflammatory biology in thyroid cancer.**

## Overview

This project develops an integrated computational framework for investigating molecular heterogeneity in thyroid cancer using matched clinical, DNA, and RNA data.

The analysis was designed around several related questions:

1. Which somatic driver alterations characterize the cohort?
2. Does driver architecture differ across demographic or clinical groups?
3. Are tumors with **active disease (AWD)** transcriptionally distinct from tumors with **no evidence of disease (NED)**?
4. Do thyroid differentiation, MAPK, PI3K–AKT, metabolic, inflammatory, and stress-response programs vary with disease status?
5. Is inflammasome activity associated with persistent disease after accounting for clinical and demographic covariates?
6. Can DNA-defined oncogenic states be integrated with RNA expression to identify biologically coherent molecular phenotypes?

The repository contains a **sanitized and reproducible implementation** of the analytical architecture. No patient-level clinical records, proprietary molecular data, PHI, internal sample identifiers, or restricted institutional files are included.

---

# Scientific Motivation

Thyroid tumors are frequently driven by alterations affecting the MAPK and PI3K–AKT pathways, but tumors carrying related oncogenic drivers can nevertheless exhibit substantial transcriptional and clinical heterogeneity.

This project therefore treats the molecular phenotype as a combination of:

```text
somatic driver architecture
          +
transcriptional state
          +
pathway activity
          +
clinical phenotype
          ↓
integrated tumor biology
```

Rather than analyzing DNA and RNA independently, the long-term goal is to determine whether specific genomic alterations correspond to transcriptional programs associated with persistent or recurrent disease.

---

# Analysis Architecture

```text
                    CLINICAL DATA
                         │
                         ▼
                Cohort harmonization
                         │
             ┌───────────┴───────────┐
             │                       │
             ▼                       ▼
       SOMATIC DNA                RNA-seq
             │                       │
      Variant QC / calls        Salmon counts
             │                       │
     Driver reconciliation      Count filtering
             │                       │
  Canonical hotspot logic          DESeq2
             │                       │
     Patient-level drivers          VST
             │                       │
       MAPK grouping          ┌──────┴──────┐
             │                │             │
             │               PCA     Differential
             │                              expression
             │                                │
             │                         Program analysis
             │                                │
             │                         Inflammasome
             │                                │
             └──────────────┬─────────────────┘
                            ▼
                    DNA–RNA integration
                            │
                            ▼
              Translational interpretation
```

---

# 1. Cohort Harmonization

Clinical metadata and molecular assay identifiers were reconciled before downstream analysis.

The harmonization workflow includes:

* molecular-to-clinical sample matching;
* disease-status normalization;
* histologic classification;
* demographic-variable harmonization;
* DNA/RNA modality availability;
* duplicate and unmatched sample detection;
* construction of analysis-specific cohorts.

The primary RNA disease-status analysis focuses on **non-medullary thyroid cancer**, because medullary thyroid carcinoma represents a biologically distinct disease arising from parafollicular C cells rather than thyroid follicular epithelial cells.

The primary disease comparison is:

```text
AWD = alive with disease / active disease
NED = no evidence of disease
```

Exploratory cohorts and confirmatory analysis populations are intentionally maintained separately.

---

# 2. RNA-seq Analysis

## Input

Gene-level RNA-seq abundance estimates were generated using **Salmon** and incorporated as gene-level count matrices.

The analysis architecture is:

```text
Salmon gene counts
        │
        ▼
sample reconciliation
        │
        ▼
non-medullary analysis cohort
        │
        ▼
low-count filtering
        │
        ▼
DESeq2
        │
        ├── differential expression
        │
        └── BH multiple-testing correction
        │
        ▼
variance-stabilizing transformation
        │
        ├── PCA
        ├── visualization
        └── transcriptional program scoring
```

## Primary differential-expression model

The primary model evaluates transcriptional differences between AWD and NED:

```r
design = ~ disease_status
```

with **NED as the reference group**.

DESeq2 models gene counts using a negative-binomial generalized linear model with empirical estimation of dispersion.

For each gene, the analysis reports:

* log2 fold change;
* standard error;
* Wald statistic;
* nominal P value;
* Benjamini–Hochberg adjusted P value.

The primary multiple-testing threshold is:

```text
FDR < 0.05
```

## Race-adjusted sensitivity model

Because demographic composition may correlate with molecular phenotype, a sensitivity analysis incorporates race group:

```r
design = ~ race_group + disease_status
```

This model asks whether the AWD-associated transcriptional signal remains detectable after accounting for race-group differences.

The adjusted analysis is interpreted as a **robustness analysis**, rather than as a replacement for the prespecified primary model.

---

# 3. Global Transcriptomic Structure

Variance-stabilized expression values are used for principal-component analysis.

```text
raw counts
   ↓
DESeq2 dataset
   ↓
variance-stabilizing transformation
   ↓
PCA
```

PCA is used to evaluate:

* global transcriptomic structure;
* potential sample outliers;
* disease-status separation;
* demographic structure;
* histologic heterogeneity;
* possible technical effects.

PCA is treated as an **unsupervised exploratory/QC analysis**, not as a disease classifier.

---

# 4. AWD versus NED Transcriptional Phenotype

The real project identified a broad transcriptional difference between AWD and NED tumors.

The primary disease-status analysis tested approximately **24,000 expressed genes**, with several hundred genes meeting FDR significance.

The strongest AWD-associated transcriptional changes included genes involved in epithelial remodeling, inflammatory signaling, metabolic adaptation, and tumor-associated cellular state.

Representative genes emerging from the disease-status analysis included:

```text
IL1A
GJB2
GJB6
SLC2A1
LAMA3
KRT15
PKP1
DSC3
IL1B
```

Importantly, a substantial portion of the transcriptional signal persisted in the race-adjusted sensitivity model.

This suggests that the AWD-associated RNA phenotype is not explained solely by demographic imbalance in the cohort.

These results remain observational and do not establish that the identified transcriptional programs cause persistent disease.

---

# 5. Thyroid-Relevant Transcriptional Programs

In addition to genome-wide differential expression, biologically prespecified gene programs were evaluated.

Programs represented in the reproducible implementation include:

### Thyroid differentiation / iodine metabolism

Examples:

```text
TG
TPO
SLC5A5
PAX8
NKX2-1
FOXE1
DIO1
DIO2
THRB
```

### MAPK signaling

```text
BRAF
NRAS
HRAS
KRAS
MAPK1
MAPK3
```

### PI3K–AKT signaling

```text
PIK3CA
PTEN
AKT1
MTOR
RPS6KB1
```

### Oxidative stress / ferroptosis

```text
GPX4
SLC7A11
NFE2L2
HMOX1
TFRC
ACSL4
FTH1
FTL
```

### EMT / invasion

```text
EPCAM
VIM
MMP9
TGFB1
```

### Inflammation / interferon response

```text
IL1A
IL1B
STAT1
CXCL9
CXCL10
```

Program-level analyses and individual-gene analyses are deliberately separated.

A pathway-level score asks whether a **coordinated transcriptional program** differs between groups, whereas gene-level differential expression asks whether a **specific transcript** differs.

These are related but statistically distinct hypotheses.

---

# 6. Inflammasome Analysis

Inflammatory signaling was evaluated as a focused biological hypothesis.

The candidate inflammasome panel includes:

```text
NLRP3
NLRC4
AIM2
PYCARD
CASP1
CASP4
CASP5
GSDMD
IL1B
```

Two complementary analyses are performed.

## Gene-level analysis

Individual inflammasome genes are compared between disease-status groups.

```text
gene expression
      ↓
AWD vs NED
      ↓
gene-level test
      ↓
BH correction across panel
```

This distinction is important because a nominally significant gene does not necessarily remain significant after correction across the entire candidate panel.

## Composite inflammasome score

Expression is standardized across genes and combined into a sample-level inflammasome score.

The adjusted model is conceptually:

```r
inflammasome_score ~
    disease_status +
    race_group +
    age_at_biopsy +
    sex +
    histology_group
```

This analysis asks whether the overall inflammatory program is associated with disease status after accounting for measured clinical and demographic covariates.

### Interpretation

In the real project, individual inflammasome genes showed relatively modest disease-status effects, while the adjusted composite analysis provided evidence that broader inflammasome activity may be associated with disease status.

This illustrates why pathway-level and single-gene inference should not be conflated.

---

# 7. Somatic Genomic Analysis

The DNA workflow was designed around an important distinction:

> **A detected somatic variant is not automatically an analysis-ready cancer driver.**

Raw somatic calls therefore undergo additional reconciliation before biological interpretation.

The conceptual workflow is:

```text
somatic variant calls
        │
        ▼
variant normalization
        │
        ▼
provisional evidence
        +
curated driver evidence
        +
canonical hotspot status
        │
        ▼
analysis-ready driver
        │
        ▼
patient-level driver matrix
```

---

# 8. Provisional versus Curated Drivers

Somatic records may originate from different evidence layers.

The project distinguishes among:

```text
raw variant
    ↓
provisional candidate
    ↓
curated driver
    ↓
canonical hotspot
    ↓
analysis-ready driver
```

A standardized variant key can be constructed from genomic and protein-level information:

```text
chromosome : position : gene : protein_change
```

This permits reconciliation across variant sources.

The public synthetic implementation contains fields such as:

```text
gene
chrom
position
protein_change
is_canonical_hotspot
provisional_support
curated_support
```

and derives:

```text
variant_key
support_class
analysis_ready_driver
```

The portfolio implementation uses a conservative demonstration rule:

```text
analysis-ready driver =
    curated support
    OR
    canonical hotspot
```

This rule demonstrates the reconciliation architecture and should **not** be interpreted as a clinical pathogenicity or actionability classifier.

---

# 9. Canonical MAPK Driver Architecture

Because thyroid cancers are strongly shaped by MAPK-pathway activation, canonical oncogenic events are collapsed into interpretable molecular groups.

The primary classification is:

```text
BRAF V600E
     │
     ├───────────────┐
     │               │
     ▼               ▼
BRAF-driven      RAS-driven
                 ├─ NRAS
                 ├─ HRAS
                 └─ KRAS

           versus

Other / no canonical MAPK hotspot
```

The reproducible implementation assigns:

```text
1. BRAF V600E
2. RAS hotspot
3. Other / no canonical MAPK hotspot
```

This reduces sparse variant-level comparisons and provides a biologically interpretable representation of thyroid oncogenic architecture.

---

# 10. Driver Associations with Clinical and Demographic Variables

Driver prevalence can first be evaluated using contingency-table methods.

For each gene:

```text
driver present / absent
        ×
clinical or demographic group
        ↓
Fisher exact test
        ↓
BH-FDR
```

Candidate findings can then be evaluated using adjusted logistic regression.

For example:

```r
glm(
    NRAS ~ race_group +
           age_at_biopsy +
           sex +
           histology_group,
    family = binomial()
)
```

This separates an unadjusted prevalence difference from an association that persists after measured covariates are incorporated.

In the real analysis, the most notable preliminary demographic pattern involved the relative distribution of **BRAF- versus RAS-driven tumors**, particularly NRAS.

These findings remain exploratory and require validation in larger cohorts.

---

# 11. DNA–RNA Integration

The central multi-omic objective is to determine whether DNA-defined tumor states correspond to transcriptional phenotypes.

Only samples with both modalities are eligible for matched integration.

```text
DNA driver matrix
        │
        │ sample ID
        ▼
matched DNA/RNA cohort
        ▲
        │ sample ID
        │
RNA expression matrix
```

Potential comparisons include:

```text
BRAF V600E
      vs
RAS hotspot
      vs
other MAPK state
```

followed by evaluation of:

* individual genes;
* thyroid differentiation;
* inflammatory programs;
* proliferation;
* metabolic state;
* oxidative stress;
* EMT/invasion.

This approach preserves the biological meaning of each modality rather than simply concatenating DNA and RNA features into a single high-dimensional matrix.

---

# 12. Real Project Findings versus Synthetic Demonstration

This distinction is critical.

## Real research project

The underlying translational project includes analyses of:

* clinical phenotype;
* somatic mutation architecture;
* RNA-seq;
* AWD versus NED;
* demographic associations;
* thyroid transcriptional programs;
* inflammasome biology;
* DNA–RNA integration.

The real analysis identified:

* a broad AWD-associated transcriptional phenotype;
* persistence of a substantial RNA signal after race adjustment;
* relatively modest single-gene inflammasome effects but evidence from adjusted composite modeling;
* strong MAPK-driver structure dominated by BRAF/RAS biology;
* preliminary demographic differences in BRAF-versus-RAS driver distribution.

The underlying patient-level data are **not public**.

## GitHub reproducibility layer

All data under:

```text
data/synthetic/
```

are completely synthetic.

The synthetic data reproduce the **structure and statistical logic** of the research workflow but do not reproduce real patients.

Therefore:

```text
synthetic sample IDs ≠ real sample IDs
synthetic counts ≠ patient expression
synthetic mutations ≠ patient variants
synthetic demographics ≠ patient demographics
synthetic effect sizes ≠ reported clinical estimates
```

Synthetic results should be interpreted only as demonstrations of computational implementation.

---

# 13. Repository Structure

```text
thyroid-cancer-multiomics/
│
├── README.md
│
├── config/
│   └── analysis_parameters.yml
│
├── data/
│   └── synthetic/
│       ├── clinical_metadata.csv
│       ├── salmon_gene_counts.tsv
│       ├── driver_calls.csv
│       └── modality_manifest.csv
│
├── scripts/
│   ├── R/
│   │   ├── 00_setup.R
│   │   ├── 01_build_analysis_metadata.R
│   │   ├── 02_deseq2_awd_ned.R
│   │   ├── 03_race_adjusted_deseq2.R
│   │   ├── 04_thyroid_program_scores.R
│   │   ├── 05_inflammasome_analysis.R
│   │   ├── 06_driver_reconciliation.R
│   │   ├── 07_mapk_groups.R
│   │   ├── 08_driver_association_models.R
│   │   ├── 09_dna_rna_integration.R
│   │   └── 10_make_figures.R
│   │
│   └── python/
│       ├── validate_inputs.py
│       └── privacy_check.py
│
├── docs/
│   ├── TECHNICAL_METHODS.md
│   ├── DATA_DICTIONARY.md
│   └── ANALYSIS_DECISION_LOG.md
│
└── .github/
    └── workflows/
        └── technical-validation.yml
```

---

# 14. Reproducibility

## Validate synthetic inputs

```bash
python scripts/python/validate_inputs.py
```

The validator checks:

* unique sample identifiers;
* correspondence between metadata and expression matrices;
* modality-manifest consistency;
* valid driver sample identifiers;
* non-negative count data.

## Privacy validation

```bash
python scripts/python/privacy_check.py
```

A lightweight privacy scanner checks public repository files for patterns associated with restricted identifiers and internal filesystem paths.

The same checks are executed through GitHub Actions.

---

# 15. Example Analysis Execution

After installing the required R/Bioconductor packages, the workflow can be executed sequentially:

```bash
Rscript scripts/R/01_build_analysis_metadata.R

Rscript scripts/R/02_deseq2_awd_ned.R

Rscript scripts/R/03_race_adjusted_deseq2.R

Rscript scripts/R/04_thyroid_program_scores.R

Rscript scripts/R/05_inflammasome_analysis.R

Rscript scripts/R/06_driver_reconciliation.R

Rscript scripts/R/07_mapk_groups.R

Rscript scripts/R/08_driver_association_models.R

Rscript scripts/R/09_dna_rna_integration.R

Rscript scripts/R/10_make_figures.R
```

Generated results are written to:

```text
results/generated/
```

---

# 16. Statistical Principles

Several principles guide the analysis.

### Multiple testing

Genome-wide and panel-level analyses use Benjamini–Hochberg FDR correction where appropriate.

### Effect size versus significance

Biological interpretation considers:

```text
effect size
+
confidence / uncertainty
+
multiple-testing correction
+
biological coherence
```

rather than nominal P values alone.

### Exploratory versus confirmatory analyses

Exploratory associations are explicitly separated from prespecified or sensitivity analyses.

### Covariate adjustment

Adjusted models are used when demographic or histologic imbalance may influence the association of interest.

### Patient-level independence

Multiple variants within the same gene are collapsed when the scientific question concerns patient-level driver prevalence.

### Multi-omic matching

DNA–RNA integration is restricted to samples with the required modalities rather than imputing unavailable molecular measurements.

---

# 17. Current Limitations

Several components of the broader project remain incomplete or require additional validation.

### Copy-number alterations

CNV-inclusive pathway analyses are not represented as completed findings in this repository.

### Gene fusions

Fusion integration remains an extension of the current somatic mutation framework.

### Autoimmune thyroiditis

Formal autoimmune-thyroiditis analyses require verified clinical or antibody-defined phenotypes before inferential modeling.

### External validation

Comparison with TCGA-THCA requires careful harmonization because institutional/clinical sequencing and TCGA data differ in:

* assay platform;
* sequencing workflow;
* clinical ascertainment;
* molecular processing;
* cohort composition.

Naive global batch correction is therefore not assumed to provide valid biological harmonization.

### Causal interpretation

All disease-status, demographic, genomic and transcriptional associations are observational.

No association in this repository should be interpreted as demonstrating causality.

---

# 18. Planned Extensions

Future analytical development includes:

```text
CNV integration
      +
fusion analysis
      +
expanded DNA–RNA modeling
      +
thyroiditis / autoimmune phenotype
      +
TCGA-THCA external validation
      +
multivariable clinical modeling
```

Additional analyses may evaluate whether genomic and transcriptional states improve stratification beyond conventional clinicopathologic variables.

---

# Skills Demonstrated

This project demonstrates practical experience with:

**Cancer genomics**

* somatic variant interpretation
* driver reconciliation
* hotspot classification
* patient-level mutation matrices
* MAPK pathway architecture

**Transcriptomics**

* Salmon
* DESeq2
* negative-binomial modeling
* VST
* PCA
* differential expression
* transcriptional program analysis

**Statistics**

* Fisher exact testing
* Wilcoxon testing
* generalized linear models
* logistic regression
* multivariable adjustment
* Benjamini–Hochberg FDR
* sensitivity analysis

**Multi-omics**

* DNA/RNA sample harmonization
* alteration-specific expression analysis
* pathway-level integration

**Programming and reproducibility**

* R
* Python
* Bash
* Git/GitHub
* configuration-driven analysis
* synthetic-data generation
* automated validation
* GitHub Actions

**Translational bioinformatics**

* clinical phenotype harmonization
* precision-oncology interpretation
* separation of exploratory and confirmatory inference
* biological interpretation of statistical results
* privacy-aware dissemination of restricted research

---

# Data Governance

This repository contains **no real patient-level data**.

The public implementation intentionally excludes:

* PHI;
* patient identifiers;
* institutional sample identifiers;
* proprietary clinical records;
* raw sequencing data;
* real MAF/VCF files;
* restricted molecular matrices;
* internal filesystem paths;
* credentials;
* collaborator-owned unpublished data.

The purpose of the repository is to demonstrate the **computational methodology, statistical reasoning, reproducibility architecture, and biological interpretation** of the project while maintaining appropriate data-governance boundaries.

---

## Author

**Patharapa “Candy” Promprasert, MS**
Bioinformatics Analyst

Research interests include cancer genomics, multi-omics integration, computational oncology, transcriptomics, epigenomics, single-cell analysis, and translational bioinformatics.
