# Load libraries
library(DESeq2)
library(airway)
library(clusterProfiler)
library(org.Hs.eg.db)
library(enrichplot)
library(ggplot2)

# ---- Step 1: Re-run DESeq2 ----
data(airway)
airway$dex <- relevel(airway$dex, ref = "untrt")
dds <- DESeqDataSet(airway, design = ~ cell + dex)
dds <- DESeq(dds)
res <- results(dds, alpha = 0.05)

# ---- Step 2: Build ranked list (Wald statistic) ----
ranks <- res$stat
names(ranks) <- rownames(res)
ranks <- ranks[!is.na(ranks)]
ranks <- sort(ranks, decreasing = TRUE)
cat("Ranked genes:", length(ranks), "\n")

# ---- Step 3: GSEA GO Biological Process ----
cat("\nRunning GSEA GO BP...\n")
set.seed(42)
gse_go <- gseGO(geneList     = ranks,
                OrgDb        = org.Hs.eg.db,
                keyType      = "ENSEMBL",
                ont          = "BP",
                minGSSize    = 15,
                maxGSSize    = 500,
                pvalueCutoff = 0.05,
                pAdjustMethod = "BH",
                verbose      = FALSE)

write.csv(as.data.frame(gse_go), "results/tables/gsea_go_bp.csv", row.names = FALSE)

# ---- Step 4: GSEA KEGG (Entrez IDs + deduplication) ----
cat("Converting to Entrez IDs for KEGG...\n")
gene_df <- bitr(names(ranks), fromType = "ENSEMBL",
                toType = "ENTREZID", OrgDb = org.Hs.eg.db)
ranks_entrez <- ranks[gene_df$ENSEMBL]
names(ranks_entrez) <- gene_df$ENTREZID

# CRITICAL FIX: deduplicate Entrez IDs (1:many mapping)
ranks_entrez <- ranks_entrez[!duplicated(names(ranks_entrez))]
ranks_entrez <- sort(ranks_entrez, decreasing = TRUE)

cat("Unique Entrez genes:", length(ranks_entrez), "\n")

cat("Running GSEA KEGG...\n")
set.seed(42)
gse_kegg <- gseKEGG(geneList     = ranks_entrez,
                    organism     = "hsa",
                    minGSSize    = 15,
                    maxGSSize    = 500,
                    pvalueCutoff = 0.05,
                    pAdjustMethod = "BH",
                    verbose      = FALSE)

write.csv(as.data.frame(gse_kegg), "results/tables/gsea_kegg.csv", row.names = FALSE)

# ---- Step 5: Print top results by |NES| ----
cat("\n--- TOP 10 GSEA GO BP (by |NES|) ---\n")
go_df <- as.data.frame(gse_go)
go_df <- go_df[order(-abs(go_df$NES)), ]
print(head(go_df[, c("ID", "Description", "setSize", "NES", "p.adjust")], 10))

cat("\n--- TOP 10 GSEA KEGG (by |NES|) ---\n")
kegg_df <- as.data.frame(gse_kegg)
kegg_df <- kegg_df[order(-abs(kegg_df$NES)), ]
print(head(kegg_df[, c("ID", "Description", "setSize", "NES", "p.adjust")], 10))

# ---- Step 6: Plots ----
cat("\nGenerating GSEA plots...\n")

top3_go <- head(go_df$ID[order(-abs(go_df$NES))], 3)
png("results/figures/gsea_go_top3.png", width = 1800, height = 1200, res = 150)
print(gseaplot2(gse_go, geneSetID = top3_go, pvalue_table = TRUE))
dev.off()

png("results/figures/gsea_go_ridge.png", width = 1600, height = 1400, res = 150)
print(ridgeplot(gse_go, showCategory = 15) + ggtitle("GSEA GO BP - Ridge Plot"))
dev.off()

cat("\nGSEA analysis complete.\n")
