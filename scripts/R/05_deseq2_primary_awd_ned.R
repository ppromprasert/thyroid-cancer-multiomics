source("scripts/R/04_prepare_counts.R")
if (!requireNamespace("DESeq2",quietly=TRUE)) stop("Install DESeq2")
library(DESeq2)
dds <- DESeqDataSetFromMatrix(
  countData=readRDS(file.path(OUT,"filtered_counts.rds")),
  colData=as.data.frame(meta) |> column_to_rownames("rna_sample_id"),
  design=~ age_at_biopsy + sex + disease_group)
dds <- DESeq(dds)
res <- results(dds,contrast=c("disease_group","AWD","NED"))
write.csv(as.data.frame(res),file.path(OUT,"DESeq2_AWD_vs_NED.csv"))
saveRDS(dds,file.path(OUT,"dds_AWD_vs_NED.rds"))
