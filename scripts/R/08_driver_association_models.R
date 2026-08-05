source("scripts/R/00_setup.R")
d <- read_csv(file.path(OUT,"analysis_ready_patient_drivers.csv"),show_col_types=FALSE)
meta <- read_csv(file.path(OUT,"analysis_metadata.csv"),show_col_types=FALSE)

genes <- sort(unique(d$gene))
tests <- map_dfr(genes,function(g){
  x <- meta |>
    mutate(mutated = sample_id %in% d$sample_id[d$gene==g])
  tab <- table(x$mutated,x$race_group=="Black")
  p <- if(all(dim(tab)==c(2,2))) fisher.test(tab)$p.value else NA_real_
  tibble(gene=g,p_value=p)
}) |>
  mutate(FDR=p.adjust(p_value,method="BH"))

write_csv(tests,file.path(OUT,"driver_race_fisher_tests.csv"))

# Example adjusted model for NRAS.
x <- meta |>
  mutate(NRAS = sample_id %in% d$sample_id[d$gene=="NRAS"])
fit <- glm(NRAS ~ race_group + age_at_biopsy + sex + histology_group,
           family=binomial(),data=x)
write_csv(broom::tidy(fit,exponentiate=TRUE,conf.int=TRUE),
          file.path(OUT,"NRAS_adjusted_logistic_model.csv"))
