# Thyroid biological programs and inflammasome modeling.
#
# Uses privacy-safe program-score examples rather than claiming direct pathway
# activation from one gene.

source("scripts/R/00_setup.R")

score_path <- file.path(SYNTH_DIR, "program_scores.csv")
meta_path <- file.path(TABLE_DIR, "rna_analysis_metadata.csv")

scores <- read_csv(score_path, show_col_types = FALSE)
meta <- read_csv(meta_path, show_col_types = FALSE)

if (!"sample_id" %in% names(scores)) stop("program_scores.csv requires sample_id")

dat <- scores |>
  inner_join(meta, by = "sample_id")

# Expected long format when possible:
# sample_id, program, score
if (all(c("program", "score", "disease_status") %in% names(dat))) {
  group_tests <- dat |>
    filter(disease_status %in% c("AWD", "NED")) |>
    group_by(program) |>
    group_modify(function(df, key) {
      a <- df$score[df$disease_status == "AWD"]
      n <- df$score[df$disease_status == "NED"]
      if (length(a) < 2 || length(n) < 2) return(tibble())
      test <- wilcox.test(a, n, exact = FALSE)
      tibble(
        AWD_median = median(a, na.rm = TRUE),
        NED_median = median(n, na.rm = TRUE),
        p_value = test$p.value
      )
    }) |>
    ungroup() |>
    mutate(FDR = p.adjust(p_value, method = "BH"))

  write_result(group_tests, "thyroid_program_group_tests.csv")
}

# Composite inflammasome score adjusted sensitivity when the required columns exist.
if (all(c("inflammasome_score", "disease_status", "race", "age", "sex", "histology") %in% names(dat))) {
  model_dat <- dat |>
    filter(
      disease_status %in% c("AWD", "NED"),
      complete.cases(inflammasome_score, disease_status, race, age, sex, histology)
    ) |>
    mutate(disease_status = relevel(factor(disease_status), ref = "NED"))

  fit <- lm(
    inflammasome_score ~ disease_status + race + age + sex + histology,
    data = model_dat
  )

  coef_tbl <- broom::tidy(fit)
  write_result(coef_tbl, "inflammasome_adjusted_model.csv")
}
