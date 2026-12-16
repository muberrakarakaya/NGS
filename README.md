# NGS Analysis Learning Journal 🧬

Welcome to my NGS learning journey! This repository documents my daily progress, practical exercises, and theoretical notes as I master Next-Generation Sequencing (NGS) data analysis.

## 📈 Progress Tracker

| Day | Topic | Key Concepts | Journal Link |
|-----|-------|--------------|--------------|
| 01 | FASTQ Format & QC | Phred scores, 4-line rule, Q20/Q30 thresholds | [Day 1](journal/2026-12-05-fastq-internals.md) |
| 02 | SAM/BAM & Alignment | BWA-MEM, SAM flags, CIGAR, `samtools` | [Day 2](journal/2026-12-06-sam-bam-alignment.md) |
| 03 | Variant Calling & VCF | `bcftools`, paired-end alignment, SNP/Indel detection | [Day 3](journal/2026-12-07-vcf-variant-calling.md) |
| 04 | RNA-seq & Counting | `featureCounts`, GTF annotation, Gene Expression | [Day 4](journal/2026-12-10-rnaseq-counting.md) |
| 05 | Differential Expression | DESeq2, SPARCL1, DUSP1, FDR | [Day 5](journal/2026-12-11-deseq2-analysis.md) |
| 06 | Visualization | PCA, Volcano Plot, ggplot2, EnhancedVolcano | [Day 6](journal/2026-12-12-visualization.md) |
| 07 | Enrichment Analysis | GO BP, KEGG, `clusterProfiler`, **CRISPLD2 validation**, cell-type-specific GC context | [Day 7](journal/2026-12-16-enrichment-analysis.md) |

## 🛠️ Environment & Tools
All analyses use the `ngs` Conda environment (`environment.yml`).
- **Data:** [ENA SRR390728](https://www.ebi.ac.uk/ena/browser/view/SRR390728) & [Bioconductor Airway](https://bioconductor.org/packages/release/data/experiment/html/airway.html)
- **Reference:** [UCSC hg38 chr22](https://hgdownload.soe.ucsc.edu/goldenPath/hg38/chromosomes/chr22.fa.gz)
- **Tools:** `FastQC`, `BWA`, `samtools`, `bcftools`, `featureCounts`, `DESeq2`, `EnhancedVolcano`, `clusterProfiler`

## ✅ Key Validation
Our DESeq2 pipeline was **independently validated** against the original study:
- **CRISPLD2** — log2FC **+2.63**, padj **4.72e-46** (matches Himes et al. 2014, log2FC ≈ 2.6)
- **SPARCL1, DUSP1, SAMHD1** — concordant with published glucocorticoid-response data
- **CACNB2, MAOA** — novel findings suggesting new testable hypotheses

## 📚 References
Numbered references are included in each journal entry. Full bibliography available in `journal/2026-12-16-enrichment-analysis.md`.
