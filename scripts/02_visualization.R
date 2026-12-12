# Load required libraries
library(DESeq2)
library(airway)
library(ggplot2)
library(EnhancedVolcano)

# 1. Prepare Data (Re-run DESeq2 briefly)
data(airway)
airway$dex <- relevel(airway$dex, ref = "untrt")
dds <- DESeqDataSet(airway, design = ~ cell + dex)
dds <- DESeq(dds)

# 2. PCA Plot
vsd <- vst(dds, blind = FALSE)
pca_plot <- plotPCA(vsd, intgroup = "dex") + 
  ggplot2::ggtitle("PCA Plot: Untreated vs Dexamethasone Treated") +
  theme_minimal()

ggsave("results/figures/pca_plot.png", plot = pca_plot, width = 8, height = 6, dpi = 300)

# 3. Volcano Plot
res <- results(dds)

png("results/figures/volcano_plot.png", width = 1200, height = 1000, res = 150)
print(EnhancedVolcano(res,
    lab = rownames(res),
    x = 'log2FoldChange',
    y = 'padj',
    title = 'Differential Expression: Dex vs Untrt',
    pCutoff = 0.1,
    FCcutoff = 1.0,
    pointSize = 2.0,
    labSize = 3.0,
    col = c('grey30', 'forestgreen', 'royalblue', 'red2'),
    legendPosition = 'right',
    legendLabSize = 10,
    drawConnectors = TRUE,
    widthConnectors = 0.5))
dev.off()

cat("\nPlots successfully saved to results/figures/\n")
