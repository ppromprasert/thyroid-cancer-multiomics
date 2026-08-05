source("scripts/R/00_setup.R")
calls <- read_csv(file.path(DATA,"driver_calls.csv"),show_col_types=FALSE)

# Standardized variant key analogous to reconciliation of provisional and curated call sources.
calls2 <- calls |>
  mutate(
    variant_key = paste(chrom, position, gene, protein_change, sep=":"),
    analysis_ready_driver = curated_support | is_canonical_hotspot,
    support_class = case_when(
      curated_support & provisional_support ~ "Provisional + curated",
      curated_support ~ "Curated only",
      provisional_support ~ "Provisional only",
      TRUE ~ "Unsupported"
    )
  )

write_csv(calls2,file.path(OUT,"reconciled_driver_calls.csv"))

patient_driver <- calls2 |>
  filter(analysis_ready_driver) |>
  distinct(sample_id,gene,.keep_all=TRUE)

write_csv(patient_driver,file.path(OUT,"analysis_ready_patient_drivers.csv"))
