# Load libraries
library(DESeq2)
library(airway)

# Load the built-in airway dataset (Asthma smooth muscle cells, control vs dexamethasone)
data(airway)
airway$dex <- relevel(airway$dex, ref = "untrt") # Set untreated as reference

# Create DESeq2 object
dds <- DESeqDataSet(airway, design = ~ cell + dex)

# Run the differential expression analysis
dds <- DESeq(dds)

# Extract results (Treatment vs Control)
res <- results(dds)

# Order by adjusted p-value (FDR)
resOrdered <- res[order(res$padj),]

# Save the results to a CSV file
dir.create("results/tables", showWarnings = FALSE, recursive = TRUE)
write.csv(as.data.frame(resOrdered), file="results/tables/deseq2_airway_results.csv")

# Print summary of results to console
cat("\n--- DESeq2 Analysis Summary ---\n")
summary(res)

cat("\n--- Top 5 Differentially Expressed Genes ---\n")
print(head(resOrdered, 5))
