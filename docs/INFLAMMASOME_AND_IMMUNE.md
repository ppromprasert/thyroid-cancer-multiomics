# Inflammasome, Thyroiditis, and Immune Analysis

## Inflammasome panel
The prespecified panel is:
`NLRP3, NLRP1, NLRC4, AIM2, PYCARD, CASP1, CASP4, CASP5, IL18, GSDMD, NFKB1, RELA, TXNIP`.

## Composite score
VST expression is standardized gene-wise, then the mean z score across available inflammasome genes is calculated per sample.

## Comparisons
The source workflow evaluates the composite score by:
- disease status
- thyroiditis evidence
- sex
- age group
- race group

Wilcoxon tests are used for two-group comparisons and Kruskal-Wallis for multi-level variables, followed by BH correction.

## Immune deconvolution
Optional MCP-counter / immunedeconv outputs are converted to long form and joined to:
- disease status
- thyroiditis
- race
- age group
- sex

Cell-type comparisons by thyroiditis use Wilcoxon tests with method-wise BH correction.

## Interpretation
The current aggregate results prioritize CASP4 as the strongest individual-gene signal and indicate that covariate adjustment materially affects interpretation of the composite inflammasome program.
