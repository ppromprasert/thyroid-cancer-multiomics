source("scripts/R/00_setup.R")
drivers <- read_csv(file.path(DATA,"analysis_ready_drivers.csv"),show_col_types=FALSE)
presence <- drivers |> distinct(dna_sample_id,gene) |> mutate(altered=1L) |>
  pivot_wider(names_from=gene,values_from=altered,values_fill=0)
write_csv(presence,file.path(OUT,"driver_presence_matrix.csv"))
