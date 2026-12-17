# Load libraries
library(DESeq2)
library(airway)
library(clusterProfiler)
library(org.Hs.eg.db)
library(enrichplot)
library(ggplot2)

# ---- Step 1: Get DE genes from DESeq2 ----
data(airway)
airway$dex <- relevel(airway$dex, ref = "untrt")
dds <- DESeqDataSet(airway, design = ~ cell + dex)
dds <- DESeq(dds)
res <- results(dds, alpha = 0.05)

# Filter significant genes: padj < 0.05 and |log2FC| > 1
sig <- res[which(res$padj < 0.05 & abs(res$log2FoldChange) > 1), ]
cat("\nNumber of significant genes:", nrow(sig), "\n")

# ---- Step 2: Convert Ensembl IDs to Entrez IDs ----
gene_df <- bitr(rownames(sig),
                fromType = "ENSEMBL",
                toType = c("ENTREZID", "SYMBOL"),
                OrgDb = org.Hs.eg.db)
cat("Genes successfully mapped to Entrez:", nrow(gene_df), "\n")

entrez_ids <- unique(gene_df$ENTREZID)

# ---- Step 3: GO Enrichment Analysis (Biological Process) ----
cat("\nRunning GO Biological Process enrichment...\n")
ego_bp <- enrichGO(gene          = entrez_ids,
                   OrgDb         = org.Hs.eg.db,
                   ont           = "BP",
                   pAdjustMethod = "BH",
                   pvalueCutoff  = 0.05,
                   qvalueCutoff  = 0.1,
                   readable      = TRUE)

write.csv(as.data.frame(ego_bp),
          "results/tables/go_bp_enrichment.csv",
          row.names = FALSE)

# ---- Step 4: KEGG Pathway Enrichment ----
cat("Running KEGG pathway enrichment...\n")
ekegg <- enrichKEGG(gene         = entrez_ids,
                    organism     = "hsa",
                    pvalueCutoff = 0.05,
                    pAdjustMethod = "BH")

write.csv(as.data.frame(ekegg),
          "results/tables/kegg_enrichment.csv",
          row.names = FALSE)

# ---- Step 5: Generate Plots ----
cat("Generating enrichment dot plots...\n")

png("results/figures/go_bp_dotplot.png", width = 1600, height = 1200, res = 150)
print(dotplot(ego_bp, showCategory = 20) +
      ggtitle("GO Biological Process Enrichment (Top 20)") +
      theme(axis.text.y = element_text(size = 10)))
dev.off()

png("results/figures/kegg_dotplot.png", width = 1600, height = 1200, res = 150)
print(dotplot(ekegg, showCategory = 20) +
      ggtitle("KEGG Pathway Enrichment (Top 20)") +
      theme(axis.text.y = element_text(size = 10)))
dev.off()

# ---- Step 6: Print Summary ----
cat("\n--- TOP 10 GO BIOLOGICAL PROCESS TERMS ---\n")
go_df <- as.data.frame(ego_bp)
print(head(go_df[, c("ID", "Description", "GeneRatio", "p.adjust", "Count")], 10))

cat("\n--- TOP 10 KEGG PATHWAYS ---\n")
kegg_df <- as.data.frame(ekegg)
print(head(kegg_df[, c("ID", "Description", "GeneRatio", "p.adjust", "Count")], 10))

cat("\nEnrichment analysis complete.\n")
