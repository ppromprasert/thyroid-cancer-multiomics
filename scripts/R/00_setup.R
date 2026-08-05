suppressPackageStartupMessages({
  library(tidyverse)
  library(DESeq2)
  library(broom)
  library(pheatmap)
})

ROOT <- normalizePath(file.path(dirname(sys.frame(1)$ofile %||% "scripts/R/00_setup.R"), "../.."), mustWork = FALSE)
DATA <- file.path(ROOT, "data", "synthetic")
OUT  <- file.path(ROOT, "results", "generated")
dir.create(OUT, recursive = TRUE, showWarnings = FALSE)

`%||%` <- function(x, y) if (is.null(x)) y else x
