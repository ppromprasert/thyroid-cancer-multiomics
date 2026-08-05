source("scripts/R/00_setup.R")
meta <- read_csv(file.path(DATA,"rna_clinical_metadata.csv"),show_col_types=FALSE) |>
  mutate(
    disease_group=factor(disease_group,levels=c("NED","AWD")),
    age_group=factor(age_group,levels=c("<45","45-54","55-64","65+")),
    younger_than_55=factor(younger_than_55,levels=c("55+","<55")),
    study_histology_group=factor(study_histology_group,
      levels=c("Papillary/Follicular/FVPTC","All other non-medullary"))
  )
stopifnot(nrow(meta)==130, sum(meta$disease_group=="NED")==91, sum(meta$disease_group=="AWD")==39)
write_csv(meta,file.path(OUT,"analysis_metadata.csv"))
