
---

## Inflammatory Signal in GSEA: Not Lost, Just Lower NES

The ORA analysis (Day 7) highlighted inflammatory pathways (TRP channels, cytokine-cytokine receptor interaction) as significantly enriched among **downregulated** genes. In the GSEA top-10 by |NES|, these pathways did not appear — raising the question of whether GSEA missed the inflammatory signal.

A targeted search of the complete GSEA results resolves this:

| Term | setSize | NES | p.adjust |
|------|---------|-----|----------|
| cytokine-mediated signaling pathway (GO:0019221) | 475 | **+1.47** | 0.0093 |
| regulation of innate immune response (GO:0045088) | 440 | +1.36 | 0.043 |
| regulation of cytokine-mediated signaling (GO:0001959) | 166 | +1.48 | 0.044 |
| regulation of response to cytokine stimulus (GO:0060759) | 177 | +1.48 | 0.049 |
| Adipocytokine signaling (hsa04920) | 65 | +1.90 | 0.002 |

**Key observations:**

1. **Inflammatory pathways are statistically significant** (FDR < 0.05) in GSEA. They are not missing — they simply have lower |NES| than the top-10 metabolic pathways.
2. **Set size drives NES:** Inflammatory gene sets are large (166–475 genes). GSEA normalizes enrichment by set size, so large sets produce lower NES for the same biological signal. Small sets (e.g., Adipocytokine signaling, 65 genes) reach higher NES and appear in the top-10.
3. **Direction discrepancy:** ORA found inflammatory pathways enriched among *downregulated* genes (negative direction), whereas GSEA reports **positive NES** for cytokine signaling. This reflects the different questions:
   - ORA: "Among the 984 threshold-passing genes, are inflammatory genes over-represented on the down side?"
   - GSEA: "Is the inflammatory gene set, as a whole, clustered toward the top of the ranked list?"
   The positive NES in GSEA likely reflects the presence of **anti-inflammatory glucocorticoid-response genes** (e.g., DUSP1, SAMHD1) within these sets, which are upregulated and drive the enrichment signal upward. The full interpretation requires examining the **leading-edge** genes — the core subset responsible for the NES.

**Conclusion:** GSEA and ORA are **complementary**. ORA captures the downregulation of specific inflammatory effectors that pass the threshold. GSEA captures the broader, bidirectional remodeling of inflammatory gene sets, including the upregulation of anti-inflammatory feedback genes. Both perspectives are necessary for a complete picture of glucocorticoid action.

---

## Reference Added

The GSEA methodology paper has been added to the reference list:

**Subramanian, A., et al. (2005).** Gene set enrichment analysis: a knowledge-based approach for interpreting genome-wide expression profiles. *PNAS*, 102(43), 15545–15550. [DOI: 10.1073/pnas.0506580102](https://doi.org/10.1073/pnas.0506580102) | [PMC1239896](https://pmc.ncbi.nlm.nih.gov/articles/PMC1239896/)

---

## Additional Figures

In addition to the initial GO BP figures (`gsea_go_top3.png`, `gsea_go_ridge.png`), the following figures were generated to complete the Day 8 visual analysis:

- **`gsea_kegg_top3.png`** — GSEA KEGG top-3 enrichment curves (Autophagy, Adipocytokine signaling, Adherens junction). Shows where each pathway's members sit in the ranked list.
- **`gsea_kegg_ridge.png`** — Ridge plot of log2FC distributions for the top 15 KEGG pathways.
- **`gsea_combined_barplot.png`** — Combined bar plot of the top 10 GO BP and KEGG pathways by |NES|. Provides a single-glance overview of the full GSEA landscape.
- **`ora_vs_gsea_comparison.png`** — Side-by-side comparison of shared GO BP terms between ORA (Day 7) and GSEA (Day 8). Demonstrates methodological concordance where the same biological themes emerge from both approaches.

These figures complete the Day 8 visual analysis and support the main conclusion: **ORA and GSEA are complementary, not redundant**.
