source("scripts/R/01_build_clinical_cohort.R")
summary <- meta |> group_by(disease_group) |> summarise(
  n=n(), age_median=median(age_at_biopsy), age_q1=quantile(age_at_biopsy,.25),
  age_q3=quantile(age_at_biopsy,.75), .groups="drop")
write_csv(summary,file.path(OUT,"synthetic_table1_summary.csv"))
