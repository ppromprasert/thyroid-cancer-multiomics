# Statistical Methods

The project uses:

- DESeq2 for count-based RNA differential expression;
- variance-stabilizing transformation for PCA and visualization;
- BH FDR for multiple-testing correction;
- Fisher exact tests for sparse categorical genomic comparisons;
- Wilcoxon / Kruskal-Wallis tests for exploratory continuous or multi-group comparisons;
- multivariable regression for adjusted RNA/inflammasome sensitivity analyses;
- pathway-level grouping to reduce instability from sparse driver counts.

Small subgroup sizes are a central limitation. Exact tests, reduced-parameter models, and sensitivity analyses are preferred over overfit multivariable models.
