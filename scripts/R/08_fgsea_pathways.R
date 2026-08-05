# Public template: uses DESeq2 statistic and Hallmark / GO BP / KEGG / Reactome.
# Requires fgsea and msigdbr.
source("scripts/R/05_deseq2_primary_awd_ned.R")
if (!requireNamespace("fgsea",quietly=TRUE) || !requireNamespace("msigdbr",quietly=TRUE))
  stop("Install fgsea and msigdbr")
res_df <- as.data.frame(res) |> rownames_to_column("gene") |> filter(!is.na(stat))
ranks <- res_df$stat; names(ranks) <- res_df$gene; ranks <- sort(ranks,decreasing=TRUE)
