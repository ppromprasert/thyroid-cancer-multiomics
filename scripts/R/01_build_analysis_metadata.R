# Harmonize privacy-safe RNA and DNA clinical metadata.

source("scripts/R/00_setup.R")

rna_path <- file.path(SYNTH_DIR, "rna_clinical_metadata.csv")
dna_path <- file.path(SYNTH_DIR, "dna_clinical_metadata.csv")

rna <- read_csv(rna_path, show_col_types = FALSE)
dna <- read_csv(dna_path, show_col_types = FALSE)

standardize_status <- function(x) {
  case_when(
    str_to_upper(x) %in% c("AWD", "ALIVE WITH DISEASE") ~ "AWD",
    str_to_upper(x) %in% c("NED", "NO EVIDENCE OF DISEASE") ~ "NED",
    TRUE ~ NA_character_
  )
}

if ("disease_status" %in% names(rna)) {
  rna <- rna |> mutate(disease_status = standardize_status(disease_status))
}
if ("disease_status" %in% names(dna)) {
  dna <- dna |> mutate(disease_status = standardize_status(disease_status))
}

# Final analyses should exclude medullary thyroid carcinoma consistently.
drop_medullary <- function(df) {
  if (!"histology" %in% names(df)) return(df)
  df |>
    filter(!str_detect(str_to_lower(histology), "medullary"))
}

rna <- drop_medullary(rna)
dna_nonmedullary <- drop_medullary(dna)

write_result(rna, "rna_analysis_metadata.csv")
write_result(dna_nonmedullary, "dna_nonmedullary_metadata.csv")
