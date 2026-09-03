# Exploratory mutation-group associations with disease status and demographics.

source("scripts/R/00_setup.R")

groups_path <- file.path(TABLE_DIR, "mapk_tert_patient_groups.csv")
meta_path <- file.path(TABLE_DIR, "dna_nonmedullary_metadata.csv")

groups <- read_csv(groups_path, show_col_types = FALSE)
meta <- read_csv(meta_path, show_col_types = FALSE)

dat <- groups |>
  inner_join(meta, by = "sample_id")

# Example exact test for MAPK group by race.
if (all(c("MAPK_group", "race") %in% names(dat))) {
  bw <- dat |>
    filter(race %in% c("Black or African American", "White"))

  if (nrow(bw) > 0) {
    tab <- table(bw$race, bw$MAPK_group)
    if (all(dim(tab) >= c(2, 2))) {
      test <- fisher.test(tab)
      write_result(
        tibble(
          comparison = "MAPK_group_by_Black_vs_White",
          p_value = test$p.value
        ),
        "mapk_race_exact_test.csv"
      )
    }
  }
}

# Example disease-status exact tests for binary features.
features <- intersect(
  c("BRAF_V600E", "RAS_hotspot", "TERT_promoter"),
  names(dat)
)

assoc <- map_dfr(features, function(feature) {
  x <- dat |>
    filter(disease_status %in% c("AWD", "NED"))

  tab <- table(x$disease_status, x[[feature]])
  if (length(tab) < 4) return(NULL)

  test <- fisher.test(tab)

  tibble(
    feature = feature,
    p_value = test$p.value
  )
}) |>
  mutate(FDR = p.adjust(p_value, method = "BH"))

write_result(assoc, "dna_disease_status_exact_tests.csv")
