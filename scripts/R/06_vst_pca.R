source("scripts/R/05_deseq2_primary_awd_ned.R")
vsd <- vst(dds,blind=FALSE)
pc <- prcomp(t(assay(vsd)),scale.=FALSE)
coords <- as.data.frame(pc$x[,1:5]) |> rownames_to_column("rna_sample_id") |>
  left_join(meta,by="rna_sample_id")
write_csv(coords,file.path(OUT,"VST_PCA_coordinates.csv"))
