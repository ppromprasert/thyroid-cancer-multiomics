# Covariate Modeling

The repository distinguishes models answering different scientific questions.

## Adjusted clinical model for AWD
Clinical association modeling evaluates whether AWD is associated with available age, sex, race, and study histology covariates:

```r
AWD ~ age_at_biopsy + sex + race_group + study_histology_group
```

Only covariates with sufficient non-missing observations and variation should enter the model.

## Primary RNA model
The source RNA workflow specifies:

```r
~ age_at_biopsy + sex + disease_group
```

with NED as reference. Samples missing required model covariates are explicitly excluded and written to QC output.

## Race-adjusted RNA sensitivity
The project materials report a separate race-adjusted sensitivity analysis in which 230 genes remained FDR-significant. The public repository records this as a completed sensitivity result, while keeping the primary source-model specification above distinct.

## Sparse DNA outcomes
Driver events can be rare. Fisher exact tests and pathway-level grouping are preferred over unstable asymptotic single-gene models. Penalized/Firth logistic modeling is appropriate for sparse multivariable follow-up.
