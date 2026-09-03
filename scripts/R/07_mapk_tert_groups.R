# Define canonical MAPK groups and TERT promoter status.

source("scripts/R/00_setup.R")

ready <- read_csv(
  file.path(SYNTH_DIR, "analysis_ready_drivers.csv"),
  show_col_types = FALSE
)

needed <- c("sample_id", "gene")
missing <- setdiff(needed, names(ready))
if (length(missing) > 0) {
  stop("Driver table missing: ", paste(missing, collapse = ", "))
}

# Use detailed protein/hotspot annotations when available.
protein_label <- if ("protein_change" %in% names(ready)) {
  as.character(ready$protein_change)
} else {
  rep(NA_character_, nrow(ready))
}

hotspot_label <- if ("hotspot" %in% names(ready)) {
  as.character(ready$hotspot)
} else {
  rep(NA_character_, nrow(ready))
}

ready2 <- ready |>
  mutate(
    protein_label = protein_label,
    hotspot_label = hotspot_label,
    braf_v600e =
      gene == "BRAF" &
      (
        str_detect(coalesce(protein_label, ""), "V600E") |
        str_detect(coalesce(hotspot_label, ""), "V600E")
      ),
    ras_hotspot =
      gene %in% c("NRAS", "HRAS", "KRAS") &
      (
        str_detect(coalesce(protein_label, ""), "Q61|G12|G13") |
        str_detect(coalesce(hotspot_label, ""), "Q61|G12|G13")
      ),
    tert_promoter = gene == "TERT"
  )

groups <- ready2 |>
  group_by(sample_id) |>
  summarise(
    BRAF_V600E = any(braf_v600e, na.rm = TRUE),
    RAS_hotspot = any(ras_hotspot, na.rm = TRUE),
    TERT_promoter = any(tert_promoter, na.rm = TRUE),
    .groups = "drop"
  ) |>
  mutate(
    MAPK_group = case_when(
      BRAF_V600E ~ "BRAF V600E",
      RAS_hotspot ~ "RAS hotspot",
      TRUE ~ "Other / no canonical MAPK hotspot"
    )
  )

write_result(groups, "mapk_tert_patient_groups.csv")
