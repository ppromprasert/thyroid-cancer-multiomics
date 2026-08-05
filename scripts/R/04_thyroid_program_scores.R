source("scripts/R/00_setup.R")
vsd <- readRDS(file.path(OUT, "vst_AWD_vs_NED.rds"))
meta <- read_csv(file.path(OUT, "analysis_metadata.csv"), show_col_types = FALSE)
expr <- assay(vsd)

programs <- list(
  mitochondrial_metabolism = c("TG","TPO","SLC5A5","DIO1","DIO2"),
  oxidative_stress_ferroptosis = c("GPX4","SLC7A11","NFE2L2","HMOX1","TFRC","ACSL4","FTH1","FTL"),
  MAPK = c("BRAF","NRAS","HRAS","KRAS","MAPK1","MAPK3"),
  PI3K_AKT = c("PIK3CA","PTEN","AKT1","MTOR","RPS6KB1"),
  thyroid_differentiation = c("TG","TPO","SLC5A5","PAX8","NKX2-1","FOXE1","DIO1","DIO2","THRB"),
  EMT_invasion = c("EPCAM","VIM","MMP9","TGFB1"),
  inflammation_interferon = c("IL1A","IL1B","STAT1","CXCL9","CXCL10")
)

score_df <- map_dfr(names(programs), function(nm) {
  g <- intersect(programs[[nm]], rownames(expr))
  tibble(
    sample_id = colnames(expr),
    program = nm,
    score = colMeans(t(scale(t(expr[g,,drop=FALSE]))), na.rm=TRUE),
    genes_detected = length(g)
  )
}) |>
  left_join(meta, by = "sample_id")

write_csv(score_df, file.path(OUT, "thyroid_program_scores.csv"))
