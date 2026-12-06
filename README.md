# NGS Analysis Learning Journal 🧬

Welcome to my NGS learning journey! This repository documents my daily progress, practical exercises, and theoretical notes as I master Next-Generation Sequencing (NGS) data analysis.

## 📈 Progress Tracker

| Day | Topic | Key Concepts | Journal Link |
|-----|-------|--------------|--------------|
| 01 | FASTQ Format & QC | Phred scores, 4-line rule, Q20/Q30 thresholds | [Day 1](journal/2026-12-05-fastq-internals.md) |
| 02 | SAM/BAM & Alignment | BWA-MEM, SAM flags, CIGAR, `samtools` | [Day 2](journal/2026-12-06-sam-bam-alignment.md) |

## 🛠️ Environment & Tools
All analyses are performed using the `ngs` Conda environment defined in `environment.yml`.
- **Data Source:** [ENA SRR390728](https://www.ebi.ac.uk/ena/browser/view/SRR390728) (Real Illumina reads)
- **Reference:** [UCSC hg38 chr22](https://hgdownload.soe.ucsc.edu/goldenPath/hg38/chromosomes/chr22.fa.gz)
- **Tools Used:** `FastQC`, `BWA`, `samtools`, `bcftools`
