source("scripts/R/13_driver_reconciliation.R")
hot <- drivers |> mutate(class=case_when(
  gene=="BRAF" & protein_change=="p.V600E" ~ "BRAF V600E",
  gene %in% c("NRAS","HRAS","KRAS") ~ "RAS hotspot",
  TRUE ~ NA_character_))
grp <- tibble(dna_sample_id=unique(read_csv(file.path(DATA,"dna_clinical_metadata.csv"),show_col_types=FALSE)$dna_sample_id)) |>
  left_join(hot |> filter(!is.na(class)) |> group_by(dna_sample_id) |>
    summarise(molecular_group=if_else(any(class=="BRAF V600E"),"BRAF V600E","RAS hotspot"),.groups="drop"),
    by="dna_sample_id") |>
  mutate(molecular_group=replace_na(molecular_group,"Other / no canonical MAPK hotspot"))
write_csv(grp,file.path(OUT,"mapk_molecular_groups.csv"))
