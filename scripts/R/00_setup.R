suppressPackageStartupMessages({
  library(tidyverse)
})
DATA <- "data/synthetic"
OUT <- "results/generated"
dir.create(OUT, recursive=TRUE, showWarnings=FALSE)
