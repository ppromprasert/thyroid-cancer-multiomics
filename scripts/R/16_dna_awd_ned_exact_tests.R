source("scripts/R/13_driver_reconciliation.R")
meta_dna <- read_csv(file.path(DATA,"dna_clinical_metadata.csv"),show_col_types=FALSE)
long <- drivers |> distinct(dna_sample_id,gene) |> mutate(altered=1L)
# Exact-test implementation should create 2x2 AWD/NED tables per gene/pathway.
