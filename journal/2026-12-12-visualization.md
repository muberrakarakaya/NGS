# Day 6 — Data Visualization (PCA and Volcano Plot)

**Date:** 2026-12-12
**Duration:** ~90 min
**Tags:** #visualization #pca #volcanoplot #ggplot2 #enhancedvolcano

## What I Learned Today

### 1. PCA (Principal Component Analysis)
PCA is a dimensionality reduction technique. RNA-seq data has thousands of dimensions (one for each gene). PCA compresses this into 2 or 3 dimensions (Principal Components) so we can visualize the overall variance and clustering of our samples [1].
- **How to read it:** Samples that cluster together have similar gene expression profiles. If treated and untreated samples separate clearly on the plot (e.g., along PC1), it means the treatment had a massive, global effect on the transcriptome.
- **Transformation:** Before PCA, we applied a Variance Stabilizing Transformation (VST) to ensure that highly expressed genes do not dominate the variance calculation.

### 2. Volcano Plot
A Volcano Plot is a scatter plot that combines statistical significance and biological magnitude of change [2].
- **X-axis:** `log2FoldChange` (Magnitude of change).
- **Y-axis:** `-log10(padj)` (Statistical significance; higher means more significant).
- **Interpretation:** 
  - Top-right: Highly upregulated genes.
  - Top-left: Highly downregulated genes.
  - Bottom: Genes with no significant change.
- **Thresholds:** We used `padj < 0.1` and `|log2FC| > 1` to color the significant genes.

## Practical Results
We generated two plots using the `airway` dataset and saved them in `results/figures/`:
1. **`pca_plot.png`**: Shows the separation between `untrt` (untreated) and `trt` (dexamethasone treated) samples.
2. **`volcano_plot.png`**: Highlights our top differentially expressed genes like SPARCL1, CACNB2, and DUSP1 with their labels.

*Note:* These visualizations are crucial for interpreting the data. They confirm that the treatment had a strong biological effect and isolate the most important genes for further investigation.

## References
1. Jolliffe, I. T., & Cadima, J. (2016). Principal component analysis: a review and recent developments. *Philosophical Transactions of the Royal Society A*. [DOI: 10.1098/rsta.2015.0202](https://doi.org/10.1098/rsta.2015.0202)
2. Blighe, K., et al. (2018). EnhancedVolcano: Publication-ready volcano plots with enhanced colouring and labeling. *R package version*. [Link](https://bioconductor.org/packages/release/bioc/html/EnhancedVolcano.html)
3. Love, M. I., et al. (2014). Moderated estimation of fold change and dispersion for RNA-seq data with DESeq2. *Genome Biology*. [DOI: 10.1186/s13059-014-0550-8](https://doi.org/10.1186/s13059-014-0550-8)

---

## Detailed Interpretation of the Plots

### PCA Plot Analysis
- **Variance Explained:** PC1 explains 48% of the variance, and PC2 explains 23%.
- **Separation:** There is a clean, clear separation between the untreated (`untrt`, red) and treated (`trt`, cyan) samples along the PC1 axis. This indicates that dexamethasone treatment caused a **massive global shift** in the transcriptome of the airway smooth muscle cells.
- **Replicates:** The biological replicates within each group cluster tightly together, demonstrating high experimental reproducibility.

### Volcano Plot Analysis
- **Top Genes:** Our key genes of interest (SPARCL1, CACNB2, DUSP1, SAMHD1, MAOA) are located at the very top of the volcano, with `-log10(padj)` values well over 100. 
- **Biological Impact:** This confirms that the changes in expression are not due to random chance but are highly significant biological responses to the glucocorticoid treatment.
