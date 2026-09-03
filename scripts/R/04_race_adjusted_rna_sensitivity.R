# Race-adjusted AWD/NED sensitivity analysis.

source("scripts/R/00_setup.R")

obj <- readRDS(file.path(RESULTS_DIR, "rna_deseq2_input.rds"))
counts <- round(obj$counts)
meta <- obj$metadata

needed <- c("sample_id", "disease_status", "race")
missing <- setdiff(needed, names(meta))
if (length(missing) > 0) stop("Missing metadata columns: ", paste(missing, collapse = ", "))

meta2 <- meta |>
  filter(
    disease_status %in% c("NED", "AWD"),
    !is.na(race),
    race != "",
    !str_detect(str_to_lower(race), "unknown")
  ) |>
  mutate(
    disease_status = relevel(factor(disease_status), ref = "NED"),
    race = factor(race)
  )

counts2 <- counts[, meta2$sample_id, drop = FALSE]

dds <- DESeqDataSetFromMatrix(
  countData = counts2,
  colData = as.data.frame(meta2),
  design = ~ race + disease_status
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

write_result(res, "rna_race_adjusted_awd_vs_ned.csv")
