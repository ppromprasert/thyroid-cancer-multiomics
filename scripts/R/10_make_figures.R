source("scripts/R/00_setup.R")
vsd <- readRDS(file.path(OUT,"vst_AWD_vs_NED.rds"))
meta <- read_csv(file.path(OUT,"analysis_metadata.csv"),show_col_types=FALSE)
res <- read_csv(file.path(OUT,"deseq2_AWD_vs_NED.csv"),show_col_types=FALSE)
mat <- assay(vsd)

pdf(file.path(OUT,"PCA_AWD_NED.pdf"),width=7,height=5)
p <- plotPCA(vsd,intgroup="disease_status",returnData=TRUE)
percentVar <- round(100*attr(p,"percentVar"))
print(ggplot(p,aes(PC1,PC2,shape=disease_status))+
        geom_point(size=2.5)+
        labs(x=paste0("PC1: ",percentVar[1],"%"),
             y=paste0("PC2: ",percentVar[2],"%"),
             title="VST PCA: synthetic AWD/NED cohort")+
        theme_bw())
dev.off()

pdf(file.path(OUT,"volcano_AWD_NED.pdf"),width=7,height=5)
plotdf <- res |> mutate(sig=!is.na(padj)&padj<.05, nlp=-log10(pvalue))
print(ggplot(plotdf,aes(log2FoldChange,nlp))+
        geom_point(aes(shape=sig),alpha=.6)+
        theme_bw()+labs(title="DESeq2 AWD vs NED",x="log2 fold change",y="-log10(P)"))
dev.off()
