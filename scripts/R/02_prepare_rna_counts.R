# Prepare Salmon-derived gene counts for DESeq2.

source("scripts/R/00_setup.R")

count_path <- file.path(SYNTH_DIR, "salmon_gene_counts.csv")
meta_path <- file.path(TABLE_DIR, "rna_analysis_metadata.csv")

counts_tbl <- read_csv(count_path, show_col_types = FALSE)
meta <- read_csv(meta_path, show_col_types = FALSE)

gene_col <- names(counts_tbl)[1]
counts <- counts_tbl |>
  column_to_rownames(gene_col) |>
  as.matrix()

if (!"sample_id" %in% names(meta)) stop("RNA metadata requires sample_id.")

meta <- meta |>
  filter(sample_id %in% colnames(counts)) |>
  arrange(match(sample_id, colnames(counts)))

counts <- counts[, meta$sample_id, drop = FALSE]

# Simple count-support filter suitable for demonstration.
keep <- rowSums(counts >= 10, na.rm = TRUE) >= max(3, ceiling(ncol(counts) * 0.10))
counts_filt <- counts[keep, , drop = FALSE]

saveRDS(
  list(counts = counts_filt, metadata = meta),
  file.path(RESULTS_DIR, "rna_deseq2_input.rds")
)
