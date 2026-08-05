source("scripts/R/00_setup.R")
source("scripts/R/06_driver_reconciliation.R")

d <- read_csv(file.path(OUT,"analysis_ready_patient_drivers.csv"),show_col_types=FALSE)
meta <- read_csv(file.path(OUT,"analysis_metadata.csv"),show_col_types=FALSE)

groups <- meta |>
  select(sample_id) |>
  left_join(
    d |>
      group_by(sample_id) |>
      summarise(
        braf_v600e = any(gene=="BRAF" & protein_change=="p.V600E"),
        ras_hotspot = any(gene %in% c("NRAS","HRAS","KRAS") & is_canonical_hotspot),
        .groups="drop"
      ),
    by="sample_id"
  ) |>
  mutate(
    across(c(braf_v600e,ras_hotspot),~replace_na(.x,FALSE)),
    mapk_group = case_when(
      braf_v600e ~ "BRAF V600E",
      ras_hotspot ~ "RAS hotspot",
      TRUE ~ "Other / no canonical MAPK hotspot"
    )
  )

write_csv(groups,file.path(OUT,"canonical_MAPK_groups.csv"))
