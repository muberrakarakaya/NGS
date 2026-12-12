# Day 5 — Differential Expression Analysis (DESeq2)

**Date:** 2026-12-11
**Duration:** ~120 min
**Tags:** #rnaseq #deseq2 #differential-expression #statistics #airway #cacnb2 #sparcl1 #dusp1 #samhd1 #maoa

## What I Learned Today

### 1. Why DESeq2?
DESeq2 uses a **negative binomial model** to handle the integer count nature and high variance of RNA-seq data. It calculates **size factors** for normalization and uses **empirical Bayes shrinkage** for fold-change estimates, making it more powerful than a simple t-test [1].

### 2. Key Metrics
- **log2FoldChange (log2FC):** Expression change on log2 scale (1 = doubled, -1 = halved).
- **padj (FDR):** Adjusted p-value controlling for multiple testing. Threshold used: `padj < 0.1`.

### 3. The Dataset (Airway)
The `airway` dataset contains RNA-seq of human airway smooth muscle cells treated with **dexamethasone** (a glucocorticoid) vs. untreated controls (4 replicates each) [2]. This provides the two-condition, multi-replicate design required for DESeq2.

## Practical Results

**Summary:** 33,469 genes tested; **2,604 upregulated** (7.8%) and **2,216 downregulated** (6.6%) at padj < 0.1. 15,451 low-count genes were filtered out.

**Top 5 Differentially Expressed Genes:**

| Ensembl ID | Gene | log2FC | Fold Change | padj | Biological Role |
|------------|------|--------|-------------|------|-----------------|
| ENSG00000152583 | **SPARCL1** | +4.57 | ~23.8x | 4.00e-132 | ECM remodeling; airway remodeling in asthma [3] |
| ENSG00000165995 | **CACNB2** | +3.29 | ~9.8x | 7.06e-131 | Calcium channel β2 subunit; muscle contraction |
| ENSG00000120129 | **DUSP1** | +2.95 | ~7.7x | 2.20e-126 | MAPK phosphatase; classic anti-inflammatory GC target [4] |
| ENSG00000101347 | **SAMHD1** | +3.77 | ~13.6x | 4.32e-126 | Immune homeostasis; suppresses type I interferon [5] |
| ENSG00000189221 | **MAOA** | +3.35 | ~10.2x | 3.96e-120 | Serotonin degradation; linked to asthma pathology [6] |

## Biological Interpretation of Top Genes

- **SPARCL1 (Hevin):** An extracellular matrix protein involved in airway remodeling. Its strong induction (~23.8x) suggests glucocorticoids regulate not only inflammation but also structural remodeling programs in the airway [3].

- **DUSP1 (MKP-1):** Dephosphorylates and inactivates MAPKs (ERK, p38, JNK), thereby suppressing inflammation. Upregulation of DUSP1 by glucocorticoids is a key mechanism of their anti-inflammatory action in asthma [4].

- **SAMHD1:** A dNTPase that restricts viral replication and dampens excessive type I interferon responses, maintaining immune homeostasis. It is known to be regulated by dexamethasone [5].

- **MAOA:** Degrades serotonin and catecholamines. Recent studies identify MAOA as a novel therapeutic target in asthma; its inhibition restores serotonin levels and reduces oxidative stress [6].

## References
1. Love, M. I., et al. (2014). Moderated estimation of fold change and dispersion for RNA-seq data with DESeq2. *Genome Biology*. [DOI: 10.1186/s13059-014-0550-8](https://doi.org/10.1186/s13059-014-0550-8)
2. Himes, B. E., et al. (2014). RNA-Seq transcriptome profiling identifies CRISPLD2 as a glucocorticoid responsive gene. *PLoS ONE*. [DOI: 10.1371/journal.pone.0092446](https://doi.org/10.1371/journal.pone.0092446)
3. Oxford Academic. (2019). Airway Smooth Muscle Transcriptomic Signatures. *American Journal of Respiratory Cell and Molecular Biology*. [Link](https://academic.oup.com/ajrcmb/article/61/1/110/8461535)
4. Hoppstädter, J., et al. (2019). Dual-Specificity Phosphatase 1 (DUSP1) as a Therapeutic Target. *Frontiers in Immunology*. [DOI: 10.3389/fimmu.2019.01446](https://doi.org/10.3389/fimmu.2019.01446)
5. DrugMap. SAMHD1 Function and Regulation. [Link](https://drugmap.idrblab.net/data/dot/details/OTBCIBC7)
6. Guo, R., et al. (2026). MAOA as a novel target in asthma. *Drug Delivery*. [DOI: 10.1080/17435889.2026.2674163](https://doi.org/10.1080/17435889.2026.2674163)
