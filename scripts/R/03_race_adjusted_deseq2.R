source("scripts/R/00_setup.R")
source("scripts/R/01_build_analysis_metadata.R")

counts <- read_tsv(file.path(DATA, "salmon_gene_counts.tsv"), show_col_types = FALSE) |>
  column_to_rownames("gene")

adj_meta <- analysis_meta |>
  filter(!race_group %in% c("Unknown"))

ids <- intersect(colnames(counts), adj_meta$sample_id)
counts <- counts[, ids, drop = FALSE]
coldata <- adj_meta |> slice(match(ids, sample_id)) |> column_to_rownames("sample_id")

keep <- rowSums(counts) >= 10
dds <- DESeqDataSetFromMatrix(round(counts[keep,]), coldata, design = ~ race_group + disease_status)
dds <- DESeq(dds)
res <- results(dds, contrast = c("disease_status","AWD","NED"), alpha = 0.05) |>
  as.data.frame() |>
  rownames_to_column("gene") |>
  arrange(padj)

write_csv(res, file.path(OUT, "deseq2_AWD_vs_NED_race_adjusted.csv"))
