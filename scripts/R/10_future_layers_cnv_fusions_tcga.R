# Future analysis roadmap.
#
# CNVs, fusions, thyroiditis, mutational signatures, and TCGA-THCA comparison
# are intentionally not represented as completed outputs.

source("scripts/R/00_setup.R")

roadmap <- tribble(
  ~layer, ~status, ~planned_analysis,
  "CNV", "pending", "gene/focal CNV burden and pathway-level association testing",
  "Fusions", "pending", "RET, PAX8-PPARG, NTRK1/3, ALK, ROS1, THADA prevalence and clinical associations",
  "Autoimmune thyroiditis", "pending", "verified pathology/antibody annotation plus immune deconvolution",
  "Mutational signatures", "pending", "environmental-stress / COSMIC signature analysis",
  "DNA-RNA integration", "staged", "matched driver/CNV/fusion features versus RNA programs",
  "TCGA-THCA", "pending", "platform-aware shared-gene and effect-size comparison"
)

write_result(roadmap, "future_analysis_roadmap.csv")
