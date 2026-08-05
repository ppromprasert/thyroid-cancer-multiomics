source("scripts/R/00_setup.R")
d <- read_csv(file.path(DATA,"program_scores.csv"),show_col_types=FALSE)
out <- d |> group_by(program) |> summarise(
  NED_median=median(score[disease_group=="NED"]),
  AWD_median=median(score[disease_group=="AWD"]),
  p_value=wilcox.test(score~disease_group,exact=FALSE)$p.value,.groups="drop") |>
  mutate(FDR=p.adjust(p_value,"BH"))
write_csv(out,file.path(OUT,"thyroid_program_tests.csv"))
