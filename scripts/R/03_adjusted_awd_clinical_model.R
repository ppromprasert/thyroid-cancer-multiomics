source("scripts/R/01_build_clinical_cohort.R")
model_df <- meta |> mutate(AWD=as.integer(disease_group=="AWD"))
fit <- glm(AWD ~ age_at_biopsy + sex + race_group + study_histology_group,
           data=model_df, family=binomial())
write.csv(summary(fit)$coefficients,file.path(OUT,"adjusted_AWD_clinical_model.csv"))
