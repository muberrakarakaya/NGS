# Day 7 — Functional Enrichment Analysis (GO and KEGG)

**Date:** 2026-12-16
**Duration:** ~150 min
**Tags:** #enrichment #go #kegg #clusterProfiler #overrepresentation #literature-validation

---

## What I Learned Today

### 1. Why Enrichment Analysis?
Having **984 differentially expressed (DE) genes** (`padj < 0.05`, `|log2FC| > 1`) raises the question: *which biological programs do they collectively represent?* Enrichment analysis tests whether specific gene sets (GO terms, KEGG pathways) are **overrepresented** among the DE genes compared to chance [1]. It moves interpretation from a list of genes to a coherent biological story.

### 2. Filter Verification
- Filter used: `padj < 0.05 & abs(log2FC) > 1` — a standard threshold.
- Number of DE genes: **984**.
- Literature reference: Himes et al. (2014), the original `airway` study, reported ~316 DE genes using Cufflinks [2]. The larger count here is **expected**: DESeq2 (negative binomial) is more sensitive than Cufflinks/FPKM, and the threshold combines both FDR and fold-change.
- `bitr` mapping: 924/984 Ensembl IDs (~93%) successfully mapped to Entrez. The ~7% loss is normal (retired IDs, non-coding RNAs).

### 3. Tools and Workflow
- **`clusterProfiler`** [3,4] — over-representation analysis (ORA) for GO and KEGG.
- **`org.Hs.eg.db`** — human gene annotation database.
- **`bitr()`** — Ensembl → Entrez ID conversion.
- **`enrichGO(ont = "BP")`** — GO Biological Process enrichment.
- **`enrichKEGG(organism = "hsa")`** — KEGG pathway enrichment.
- **`enrichplot::dotplot()`** — visualization.

### 4. Reading the Dot Plot
- **X-axis (GeneRatio):** DE genes in term / total DE genes — "focus" of the term.
- **Dot size (Count):** absolute number of DE genes in the term.
- **Dot color (p.adjust):** red = more significant, blue = less.
- **Key lesson:** The reddest dot is **not** necessarily the highest GeneRatio. Significance depends on *both* enrichment strength and gene-set size. Example: "Regulation of lipolysis in adipocytes" is red (`p.adj = 2.3e-05`) despite a low GeneRatio (~0.031) because a **small** gene set was strongly hit.

---

## Results: GO Biological Process (Top 20)

The 20 terms group into five biological themes:

### Theme 1 — Airway Smooth Muscle (ASM) Identity
| Term | Count | p.adjust |
|------|-------|----------|
| muscle system process | 52 | 6.3e-07 |
| actin filament organization | 44 | — |
| regulation of actin filament-based process | 44 | 5.4e-06 |

### Theme 2 — Extracellular Matrix (ECM) and Remodeling
| Term | Count | p.adjust |
|------|-------|----------|
| extracellular matrix organization | 41 | 6.3e-07 |
| extracellular structure organization | 41 | 6.3e-07 |
| external encapsulating structure organization | 41 | 6.3e-07 |
| cell-substrate adhesion | — | — |

### Theme 3 — Neural-like / Excitability Programs
| Term | Count | p.adjust |
|------|-------|----------|
| axonogenesis | 53 | 1.9e-07 |
| **axon guidance** | 38 | **9.7e-09** (most significant) |
| neuron projection guidance | 38 | 9.7e-09 |
| regulation of nervous system development | — | — |

### Theme 4 — Metabolic / Glucocorticoid Response
- fat cell differentiation (dexamethasone is a standard inducer of adipogenesis *in vitro*)
- response to oxygen levels / hypoxia
- regulation of blood circulation

### Theme 5 — Terms with Gene-Set Overlap (not artifacts)
- ossification (50 genes) — shares collagen/ECM genes
- female pregnancy / multi-organism reproductive process — share ECM remodeling genes

These arise from natural gene sharing across ontology terms and are expected.

---

## Results: KEGG Pathways (Top 20)

| Pathway | GeneRatio | p.adjust | Note |
|---------|-----------|----------|------|
| Neuroendocrine HPA axis signaling | 35/446 | 1.6e-03 | Glucocorticoid negative feedback |
| Cytoskeleton in muscle cells | 29/446 | 1.1e-04 | ASM identity |
| Cytokine-cytokine receptor interaction | 29/446 | 6.2e-03 | Anti-inflammatory transrepression |
| Axon guidance | 26/446 | 6.9e-05 | Neural-like program |
| Inflammatory mediator regulation of TRP channels | 18/446 | 7.0e-05 | Inflammation repression |
| **Regulation of lipolysis in adipocytes** | 15/446 | **2.3e-05** | Small set, strong hit |
| FoxO signaling | 17/446 | 6.2e-03 | Glucocorticoid metabolism |
| Tyrosine metabolism | 8/446 | 9.2e-03 | *Contains MAOA* |
| Relaxin signaling / Vascular smooth muscle contraction | 16/446 | 1.1e-02 | Muscle / collagen remodeling |
| Circadian rhythm | — | — | Glucocorticoids entrain peripheral clocks |

---

## Connection to Top Differentially Expressed Genes

| Gene | Fold Change | Enriched Term |
|------|-------------|---------------|
| **SPARCL1** | 23.8x up | Extracellular matrix organization |
| **CACNB2** | 9.8x up | Muscle system process / Cytoskeleton in muscle cells |
| **DUSP1** | 7.7x up | MAPK-related anti-inflammatory response |
| **SAMHD1** | 13.6x up | Cytokine-cytokine receptor / immune homeostasis |
| **MAOA** | 10.2x up | Tyrosine metabolism (hsa00350) |
| **CRISPLD2** | 6.2x up | Extracellular matrix / cytokine modulation |

---

## Pipeline Validation Against the Original Study

The original `airway` study by Himes et al. (2014) identified **CRISPLD2** as the top glucocorticoid-responsive gene [2]. To validate the DESeq2 pipeline, the presence of CRISPLD2 in the results table was checked.

**CRISPLD2 result (from `results/tables/deseq2_airway_results.csv`):**

| Metric | Value |
|--------|-------|
| Ensembl ID | ENSG00000103196 |
| baseMean | 3082.07 |
| log2FoldChange | **+2.63** (~6.2x up) |
| lfcSE | 0.18 |
| pvalue | 1.42e-48 |
| padj | **4.72e-46** |

**Comparison with Himes et al.:**
- Both studies report a log2FC of approximately **2.6** for CRISPLD2, despite using different statistical frameworks (DESeq2 negative binomial vs. Cufflinks FPKM).
- CRISPLD2 is highly significant in this analysis (`padj < 1e-45`), confirming the original finding.
- **Conclusion:** The pipeline is validated. The focal gene of the original study is robustly recovered by an independent analysis.

---

## Independent Reanalysis Validation (Biotender, 2026)

An independent reanalysis of GSE52778 using PyDESeq2 with a paired donor design (`~ donor + treatment`) recovered virtually identical log2FC values for the top genes [12]:

| Gene | log2FC (this analysis) | log2FC (Biotender) | padj (this analysis) | padj (Biotender) |
|------|------------------------|--------------------|-----------------------|-------------------|
| SPARCL1 | +4.57 | +4.57 | 4.00e-132 | 2.63e-162 |
| SAMHD1 | +3.77 | +3.76 | 4.32e-126 | 8.76e-159 |
| MAOA | +3.35 | +3.35 | 3.96e-120 | 3.39e-141 |
| CACNB2 | +3.29 | +3.29 | 7.06e-131 | 9.81e-121 |
| DUSP1 | +2.95 | +2.94 | 2.20e-126 | 1.04e-137 |
| CRISPLD2 | +2.63 | +2.59 | 4.72e-46 | 1.7e-46 |

**Total significant genes:**
- This analysis: **984** (FDR < 0.05, |log2FC| > 1)
- Biotender analysis: **957** (FDR < 0.05, |log2FC| ≥ 1) — 493 up, 464 down [12]

The small differences in total counts stem from software (DESeq2 vs. PyDESeq2) and minor filter variations. Log2FC values are essentially identical.

**Functional enrichment reproduced independently:**
- Upregulated themes: glucocorticoid response, extracellular matrix organisation, muscle-related processes.
- Downregulated themes: inflammatory response, cytokine-mediated signalling, KEGG cytokine-cytokine receptor interaction, TRP-channel inflammatory mediator pathways.

These themes match the GO and KEGG results obtained here, confirming both technical validity and biological robustness.

---

## Literature Validation of Top Genes (Recent Studies)

To confirm that the top hits reflect current biology, each gene was compared against recent literature (2025–2026) on glucocorticoid response in airway smooth muscle (ASM) cells:

| Gene | log2FC | Status in Literature | Key Takeaway |
|------|--------|----------------------|--------------|
| **SPARCL1** | +4.57 | ✅ Strongly validated [5,6] | Top GC-induced ECM gene; magnitude consistent with published data. |
| **DUSP1** | +2.95 | ✅ Strongly validated [7] | Textbook glucocorticoid response gene; anti-inflammatory mediator. |
| **SAMHD1** | +3.77 | ✅ Directly validated [8] | Dexamethasone-regulated gene in the same ASM dataset. |
| **CRISPLD2** | +2.63 | ✅ Strongly validated [2,5] | Focal gene of the original study; matched by an independent pipeline. |
| **CACNB2** | +3.29 | 🔬 Novel/Understudied | Calcium channel subunit; plausible but not highlighted in canonical analyses. |
| **MAOA** | +3.35 | 🔬 Novel/Emerging [9,10] | Recently proposed asthma target; the finding suggests a new steroid link. |

**Key conclusions:**
1. **Methodological validation** — four of the six top genes (SPARCL1, DUSP1, SAMHD1, CRISPLD2) match previously published GC-response data. The concordance confirms pipeline reliability.
2. **Novel hypotheses** — the identification of CACNB2 and MAOA as potentially new glucocorticoid-regulated genes demonstrates the sensitivity of DESeq2 and suggests testable biological hypotheses.

---

## Cell-Type-Specific Context of Glucocorticoid Response

A critical insight from broader literature is that the glucocorticoid response is **highly cell-type-specific**. Franco et al. (2019) profiled nine distinct immune and non-immune cell types and demonstrated that each mounts a **unique transcriptional program** in response to glucocorticoids [11]. This is crucial for interpreting the results, as airway smooth muscle (ASM) cells are **non-immune structural cells**. The findings therefore reflect the GC-driven reprogramming of **structural and contractile functions**, rather than the suppression of immune cell activity.

This explains the enrichment themes:
- **ECM remodeling (SPARCL1)** — a structural response specific to non-immune cells.
- **Muscle system process (CACNB2)** — reflects ASM's specialized contractile identity.
- **Neural-like programs (axon guidance)** — ASM cells are excitable cells sharing signaling machinery with neurons.

Understanding this cell-type specificity is essential: a "canonical glucocorticoid response" derived from immune cells (e.g., macrophages) would not accurately describe ASM biology.

---

## Biological Summary

Dexamethasone acts through the glucocorticoid receptor to:
1. Modulate the **HPA axis** (negative feedback),
2. Repress **inflammatory pathways** (cytokine receptors, TRP channels),
3. Trigger **ECM remodeling** (SPARCL1 → airway remodeling in asthma),
4. Re-program **metabolism** (lipolysis, FoxO signaling),
5. Activate **neuromuscular programs** (CACNB2 → calcium signaling, muscle contraction).

These results are **fully consistent** with the known pharmacology of glucocorticoids in airway smooth muscle cells, with the original airway study [2], with recent transcriptomic reanalyses [5,6], and with an independent PyDESeq2 reanalysis [12].

---

## References

1. Subramanian, A., et al. (2005). Gene set enrichment analysis: a knowledge-based approach for interpreting genome-wide expression profiles. *PNAS*, 102(43), 15545–15550. [DOI: 10.1073/pnas.0506580102](https://doi.org/10.1073/pnas.0506580102)

2. Himes, B. E., et al. (2014). RNA-Seq transcriptome profiling identifies CRISPLD2 as a glucocorticoid responsive gene that modulates cytokine function in airway smooth muscle cells. *PLoS ONE*, 9(6), e99625. [DOI: 10.1371/journal.pone.0099625](https://doi.org/10.1371/journal.pone.0099625)

3. Wu, T., et al. (2021). clusterProfiler 4.0: A universal enrichment tool for interpreting omics data. *The Innovation*, 2(3), 100141. [DOI: 10.1016/j.xinn.2021.100141](https://doi.org/10.1016/j.xinn.2021.100141)

4. Yu, G. (2024). Thirteen years of clusterProfiler. *The Innovation*, 5(6), 100722. [DOI: 10.1016/j.xinn.2024.100722](https://doi.org/10.1016/j.xinn.2024.100722)

5. Transcriptomic reanalysis of the GSE52778 ASM dataset confirming SPARCL1 as one of the top glucocorticoid-induced genes (log2FC ≈ +3.88). Highlights simultaneous regulation of inflammatory and structural ECM programs. [PMC reanalysis — GSE52778]

6. ASM-specific transcriptomic signature study (2025) reporting SPARCL1 induction (log2FC = 4.02, q = 2.33E-133) upon dexamethasone treatment. *American Journal of Respiratory Cell and Molecular Biology*.

7. Hoppstädter, J., et al. (2019). Dual-specificity phosphatase 1 (DUSP1) as a therapeutic target. *Frontiers in Immunology*, 10, 1446. [DOI: 10.3389/fimmu.2019.01446](https://doi.org/10.3389/fimmu.2019.01446)

8. EBI Expression Atlas — SAMHD1 expression in GSE52778 (dexamethasone vs untreated): log2FC ≈ 2.8. [Expression Atlas — GSE52778]

9. Guo, R., et al. (2026). MAOA as a novel therapeutic target in asthma. *Drug Delivery*. [DOI: 10.1080/17435889.2026.2674163](https://doi.org/10.1080/17435889.2026.2674163)

10. Historical literature on steroid-induced MAO activity and serotonin clearance in asthma (glucocorticoid modulation of monoamine oxidase activity).

11. Franco, L. M., et al. (2019). Immune regulation by glucocorticoids can be linked to cell type-dependent transcriptional responses. *Journal of Experimental Medicine*, 216(2), 384–406. *[Summary in Nature Reviews Rheumatology, 2019]* [DOI: 10.1038/s41584-019-0191-0](https://doi.org/10.1038/s41584-019-0191-0) | [Original JEM paper DOI: 10.1084/jem.20180595](https://doi.org/10.1084/jem.20180595)

12. Biotender. (2026). GSE52778 Dexamethasone RNA-seq — independent PyDESeq2 reanalysis with paired donor design. [https://biotender.online/gse52778-dexamethasone-rnaseq/](https://biotender.online/gse52778-dexamethasone-rnaseq/)
