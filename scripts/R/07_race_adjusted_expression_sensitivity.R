# Sensitivity scaffold aligned to the project-reported race-adjusted analysis.
# The primary source model remains: ~ age_at_biopsy + sex + disease_group.
# Before reproducing the private race-adjusted result exactly, verify its final
# source formula and complete-case cohort in the restricted analysis notebook.
source("scripts/R/04_prepare_counts.R")
if (!requireNamespace("DESeq2",quietly=TRUE)) stop("Install DESeq2")
library(DESeq2)
d <- meta |> filter(!is.na(race_group), race_group!="Unknown")
m <- readRDS(file.path(OUT,"filtered_counts.rds"))[,d$rna_sample_id,drop=FALSE]
dds_race <- DESeqDataSetFromMatrix(m,as.data.frame(d)|>column_to_rownames("rna_sample_id"),
  design=~ age_at_biopsy + sex + race_group + disease_group)
dds_race <- DESeq(dds_race)
write.csv(as.data.frame(results(dds_race,contrast=c("disease_group","AWD","NED"))),
          file.path(OUT,"DESeq2_race_adjusted_sensitivity.csv"))
