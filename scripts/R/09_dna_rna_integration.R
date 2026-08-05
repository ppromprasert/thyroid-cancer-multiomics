source("scripts/R/00_setup.R")
vsd <- readRDS(file.path(OUT,"vst_AWD_vs_NED.rds"))
expr <- assay(vsd)
drivers <- read_csv(file.path(OUT,"analysis_ready_patient_drivers.csv"),show_col_types=FALSE)
mapk <- read_csv(file.path(OUT,"canonical_MAPK_groups.csv"),show_col_types=FALSE)

# Integration example: compare expression by canonical MAPK group only among matched RNA samples.
matched <- mapk |> filter(sample_id %in% colnames(expr))
targets <- intersect(c("IL1A","IL1B","MKI67","CXCL9","CXCL10","BRAF","NRAS"),rownames(expr))

long <- as.data.frame(t(expr[targets,matched$sample_id,drop=FALSE])) |>
  rownames_to_column("sample_id") |>
  left_join(matched,by="sample_id") |>
  pivot_longer(all_of(targets),names_to="gene",values_to="expression")

write_csv(long,file.path(OUT,"dna_rna_mapk_expression_long.csv"))
