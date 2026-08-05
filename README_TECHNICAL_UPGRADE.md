# Thyroid Cancer Multi-Omics — Technical Portfolio Upgrade

This package is an **overlay** for the existing `thyroid-cancer-multiomics` GitHub repository. It adds structurally faithful synthetic inputs and executable analysis modules modeled on the real project workflow.

## Added technical components
- synthetic clinical metadata;
- synthetic Salmon-like gene counts;
- synthetic provisional/curated somatic-driver table;
- DESeq2 AWD/NED analysis;
- race-adjusted DESeq2 sensitivity model;
- VST/PCA;
- thyroid transcriptional-program scoring;
- gene-level and adjusted inflammasome analyses;
- variant-key driver reconciliation;
- canonical BRAF/RAS MAPK grouping;
- Fisher/FDR and adjusted logistic driver analyses;
- matched DNA–RNA integration;
- technical methods, data dictionary and decision log;
- input/privacy validation.

## Real-project grounding
The real project uses Salmon counts → filtering → DESeq2/VST → PCA → AWD/NED differential expression and sensitivity models, while the DNA workflow reconciles curated/provisional calls into patient-level drivers and MAPK groups. The project also separates individual-gene inflammasome results from adjusted composite-score inference.

## Synthetic-data boundary
None of the synthetic counts, mutation calls, demographics or sample IDs correspond to actual patients. They exist solely to make the analytical workflow executable and reviewable on GitHub.
