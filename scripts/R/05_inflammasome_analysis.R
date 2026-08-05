source("scripts/R/00_setup.R")
vsd <- readRDS(file.path(OUT, "vst_AWD_vs_NED.rds"))
meta <- read_csv(file.path(OUT, "analysis_metadata.csv"), show_col_types = FALSE)
expr <- assay(vsd)

inflammasome <- c("NLRP3","NLRC4","AIM2","PYCARD","CASP1","CASP4","CASP5","GSDMD","IL1B")
genes <- intersect(inflammasome, rownames(expr))

long <- as.data.frame(t(expr[genes,,drop=FALSE])) |>
  rownames_to_column("sample_id") |>
  pivot_longer(-sample_id, names_to="gene", values_to="expression") |>
  left_join(meta, by="sample_id")

gene_tests <- long |>
  group_by(gene) |>
  summarise(
    NED_median = median(expression[disease_status=="NED"], na.rm=TRUE),
    AWD_median = median(expression[disease_status=="AWD"], na.rm=TRUE),
    p_value = wilcox.test(expression ~ disease_status)$p.value,
    .groups="drop"
  ) |>
  mutate(FDR = p.adjust(p_value, method="BH"))

zmat <- t(scale(t(expr[genes,,drop=FALSE])))
score <- tibble(sample_id=colnames(zmat), inflammasome_score=colMeans(zmat,na.rm=TRUE)) |>
  left_join(meta,by="sample_id")

fit <- lm(inflammasome_score ~ disease_status + race_group + age_at_biopsy + sex + histology_group, data=score)
adj <- broom::tidy(fit, conf.int=TRUE)

write_csv(gene_tests,file.path(OUT,"inflammasome_gene_tests.csv"))
write_csv(score,file.path(OUT,"inflammasome_scores.csv"))
write_csv(adj,file.path(OUT,"inflammasome_adjusted_model.csv"))
