# Load libraries
library(clusterProfiler)
library(enrichplot)
library(ggplot2)
library(DESeq2)
library(airway)
library(org.Hs.eg.db)

# ---- Reconstruct GSEA objects (fast: reload from saved CSVs would lose gseaResult class) ----
data(airway)
airway$dex <- relevel(airway$dex, ref = "untrt")
dds <- DESeqDataSet(airway, design = ~ cell + dex)
dds <- DESeq(dds)
res <- results(dds, alpha = 0.05)

ranks <- res$stat
names(ranks) <- rownames(res)
ranks <- ranks[!is.na(ranks)]
ranks <- sort(ranks, decreasing = TRUE)

# Re-run GSEA GO and KEGG (needed for gseaplot2/ridgeplot objects)
cat("Recomputing GSEA objects...\n")
set.seed(42)
gse_go <- gseGO(geneList = ranks, OrgDb = org.Hs.eg.db, keyType = "ENSEMBL",
                ont = "BP", minGSSize = 15, maxGSSize = 500,
                pvalueCutoff = 0.05, pAdjustMethod = "BH", verbose = FALSE)

gene_df <- bitr(names(ranks), fromType = "ENSEMBL",
                toType = "ENTREZID", OrgDb = org.Hs.eg.db)
ranks_entrez <- ranks[gene_df$ENSEMBL]
names(ranks_entrez) <- gene_df$ENTREZID
ranks_entrez <- ranks_entrez[!duplicated(names(ranks_entrez))]
ranks_entrez <- sort(ranks_entrez, decreasing = TRUE)

set.seed(42)
gse_kegg <- gseKEGG(geneList = ranks_entrez, organism = "hsa",
                    minGSSize = 15, maxGSSize = 500,
                    pvalueCutoff = 0.05, pAdjustMethod = "BH", verbose = FALSE)

# ---- Figure 1: GSEA KEGG top 3 enrichment curves ----
cat("Generating GSEA KEGG top 3 plot...\n")
kegg_df <- as.data.frame(gse_kegg)
kegg_df <- kegg_df[order(-abs(kegg_df$NES)), ]
top3_kegg <- head(kegg_df$ID, 3)

png("results/figures/gsea_kegg_top3.png", width = 1800, height = 1200, res = 150)
print(gseaplot2(gse_kegg, geneSetID = top3_kegg, pvalue_table = TRUE))
dev.off()

# ---- Figure 2: GSEA KEGG ridge plot ----
cat("Generating GSEA KEGG ridge plot...\n")
png("results/figures/gsea_kegg_ridge.png", width = 1600, height = 1400, res = 150)
print(ridgeplot(gse_kegg, showCategory = 15) +
      ggtitle("GSEA KEGG - Ridge Plot"))
dev.off()

# ---- Figure 3: Combined bar plot (GO + KEGG by |NES|) ----
cat("Generating combined bar plot...\n")
go_df <- as.data.frame(gse_go)
go_df <- go_df[order(-abs(go_df$NES)), ]
go_top <- head(go_df[, c("Description", "NES", "p.adjust")], 10)
go_top$Source <- "GO BP"

kegg_top <- head(kegg_df[, c("Description", "NES", "p.adjust")], 10)
kegg_top$Source <- "KEGG"

combined <- rbind(go_top, kegg_top)
combined$neg_log10_padj <- -log10(combined$p.adjust)
combined$Direction <- ifelse(combined$NES > 0, "Up (positive NES)", "Down (negative NES)")

png("results/figures/gsea_combined_barplot.png", width = 1800, height = 1400, res = 150)
print(
  ggplot(combined, aes(x = reorder(Description, NES), y = NES, fill = Source)) +
    geom_col() +
    coord_flip() +
    scale_fill_manual(values = c("GO BP" = "#3B8FC4", "KEGG" = "#E67E22")) +
    labs(title = "Top 10 GSEA GO BP and KEGG Pathways (by |NES|)",
         x = NULL, y = "Normalized Enrichment Score (NES)") +
    theme_minimal(base_size = 11) +
    theme(legend.position = "bottom",
          plot.title = element_text(face = "bold"))
)
dev.off()

# ---- Figure 4: ORA vs GSEA comparison (shared terms) ----
cat("Generating ORA vs GSEA comparison plot...\n")
ora_go <- read.csv("results/tables/go_bp_enrichment.csv")
ora_go$neg_log10_padj <- -log10(ora_go$p.adjust)
ora_go$Source <- "ORA"
ora_go$Log2FC_direction <- "Downregulated"

# Build a comparable table for GSEA GO
gsea_go_tbl <- go_df[, c("Description", "NES", "p.adjust")]
gsea_go_tbl$neg_log10_padj <- -log10(gsea_go_tbl$p.adjust)
gsea_go_tbl$Source <- "GSEA"

# Overlap: top ORA terms that are also present in GSEA
shared_terms <- intersect(head(ora_go$Description, 20), gsea_go_tbl$Description)
cat("Shared GO terms (ORA top-20 ∩ GSEA):", length(shared_terms), "\n")

if (length(shared_terms) > 0) {
  ora_shared <- ora_go[ora_go$Description %in% shared_terms,
                       c("Description", "neg_log10_padj", "Source")]
  gsea_shared <- gsea_go_tbl[gsea_go_tbl$Description %in% shared_terms,
                             c("Description", "neg_log10_padj", "Source")]
  comp <- rbind(ora_shared, gsea_shared)

  png("results/figures/ora_vs_gsea_comparison.png",
      width = 1600, height = 1200, res = 150)
  print(
    ggplot(comp, aes(x = reorder(Description, neg_log10_padj),
                     y = neg_log10_padj, fill = Source)) +
      geom_col(position = "dodge") +
      coord_flip() +
      labs(title = "ORA vs GSEA: Shared GO BP Terms",
           x = NULL, y = "-log10(p.adjust)") +
      theme_minimal(base_size = 11) +
      theme(legend.position = "bottom")
  )
  dev.off()
}

cat("\nAll GSEA figures saved to results/figures/\n")
