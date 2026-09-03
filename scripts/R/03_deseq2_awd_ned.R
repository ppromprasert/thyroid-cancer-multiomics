# Primary AWD versus NED DESeq2 model.

source("scripts/R/00_setup.R")

obj <- readRDS(file.path(RESULTS_DIR, "rna_deseq2_input.rds"))
counts <- round(obj$counts)
meta <- obj$metadata

meta <- meta |>
  filter(disease_status %in% c("NED", "AWD")) |>
  mutate(disease_status = relevel(factor(disease_status), ref = "NED"))

counts <- counts[, meta$sample_id, drop = FALSE]

dds <- DESeqDataSetFromMatrix(
  countData = counts,
  colData = as.data.frame(meta),
  design = ~ disease_status
)

dds <- DESeq(dds)

res <- results(
  dds,
  contrast = c("disease_status", "AWD", "NED"),
  alpha = 0.05
) |>
  as.data.frame() |>
  rownames_to_column("gene") |>
  as_tibble() |>
  arrange(padj)

write_result(res, "rna_awd_vs_ned_deseq2.csv")

summary_tbl <- tibble(
  metric = c(
    "genes_tested",
    "FDR_lt_0.05",
    "higher_AWD_FDR_lt_0.05_absLFC_ge_1",
    "higher_NED_FDR_lt_0.05_absLFC_ge_1"
  ),
  value = c(
    nrow(res),
    sum(res$padj < 0.05, na.rm = TRUE),
    sum(res$padj < 0.05 & res$log2FoldChange >= 1, na.rm = TRUE),
    sum(res$padj < 0.05 & res$log2FoldChange <= -1, na.rm = TRUE)
  )
)

write_result(summary_tbl, "rna_awd_vs_ned_summary.csv")
