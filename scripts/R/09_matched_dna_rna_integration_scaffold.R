# Staged matched DNA-RNA integration scaffold.
#
# This script documents the intended integration layer but does not claim that
# the full CNV/fusion-inclusive multi-omics analysis is complete.

source("scripts/R/00_setup.R")

manifest_path <- file.path(SYNTH_DIR, "modality_manifest.csv")
groups_path <- file.path(TABLE_DIR, "mapk_tert_patient_groups.csv")
program_path <- file.path(SYNTH_DIR, "program_scores.csv")

manifest <- read_csv(manifest_path, show_col_types = FALSE)
groups <- read_csv(groups_path, show_col_types = FALSE)
programs <- read_csv(program_path, show_col_types = FALSE)

if (!"sample_id" %in% names(manifest)) stop("modality_manifest.csv requires sample_id")

integration <- manifest |>
  left_join(groups, by = "sample_id") |>
  left_join(programs, by = "sample_id")

write_result(integration, "matched_dna_rna_integration_scaffold.csv")
