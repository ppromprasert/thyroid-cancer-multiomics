source("scripts/R/13_driver_reconciliation.R")
prev <- drivers |> distinct(dna_sample_id,gene) |> count(gene,name="n_mutated") |>
  mutate(prevalence_percent=100*n_mutated/139) |> arrange(desc(n_mutated))
write_csv(prev,file.path(OUT,"driver_prevalence.csv"))
