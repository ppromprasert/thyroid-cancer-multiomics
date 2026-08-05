source("scripts/R/00_setup.R")

meta <- read_csv(file.path(DATA, "clinical_metadata.csv"), show_col_types = FALSE)
manifest <- read_csv(file.path(DATA, "modality_manifest.csv"), show_col_types = FALSE)

analysis_meta <- meta |>
  inner_join(manifest, by = "sample_id") |>
  mutate(
    disease_status = factor(disease_status, levels = c("NED","AWD")),
    race_group = factor(race_group),
    sex = factor(sex),
    histology_group = factor(histology_group)
  ) |>
  filter(disease_status %in% c("NED","AWD"))

stopifnot(!anyDuplicated(analysis_meta$sample_id))
write_csv(analysis_meta, file.path(OUT, "analysis_metadata.csv"))
