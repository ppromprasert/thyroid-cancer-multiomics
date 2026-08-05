source("scripts/R/01_build_clinical_cohort.R")
counts <- read_csv(file.path(DATA,"salmon_gene_counts.csv"),show_col_types=FALSE) |>
  column_to_rownames("gene")
stopifnot(setequal(colnames(counts),meta$rna_sample_id))
counts <- counts[,meta$rna_sample_id,drop=FALSE]
keep <- rowSums(counts)>=10 & rowSums(counts>0)>=3
write_csv(tibble(gene=rownames(counts),keep=keep),file.path(OUT,"gene_filter_qc.csv"))
saveRDS(round(as.matrix(counts[keep,,drop=FALSE])),file.path(OUT,"filtered_counts.rds"))
