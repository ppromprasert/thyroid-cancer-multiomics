# Reconcile privacy-safe provisional / curated driver calls into a patient-level
# analysis-ready driver table.

source("scripts/R/00_setup.R")

driver_path <- file.path(SYNTH_DIR, "driver_calls.csv")
ready_path <- file.path(SYNTH_DIR, "analysis_ready_drivers.csv")

drivers <- read_csv(driver_path, show_col_types = FALSE)

# If a curated analysis-ready file is provided, use it as the conservative
# public demonstration layer. The internal research workflow may additionally
# reconcile provisional and curated variant keys.
if (file.exists(ready_path)) {
  ready <- read_csv(ready_path, show_col_types = FALSE)
} else {
  ready <- drivers
}

needed <- c("sample_id", "gene")
missing <- setdiff(needed, names(ready))
if (length(missing) > 0) stop("Driver table missing: ", paste(missing, collapse = ", "))

patient_gene <- ready |>
  distinct(sample_id, gene) |>
  mutate(mutated = 1L)

prevalence <- patient_gene |>
  count(gene, name = "n_mutated") |>
  mutate(prevalence_percent = 100 * n_mutated / n_distinct(patient_gene$sample_id)) |>
  arrange(desc(n_mutated))

write_result(patient_gene, "patient_gene_driver_matrix_long.csv")
write_result(prevalence, "driver_prevalence_from_synthetic.csv")
