# NGS Analysis Learning Journal 🧬

Welcome to my NGS learning journey! This repository documents my daily progress, practical exercises, and theoretical notes as I master Next-Generation Sequencing (NGS) data analysis.

## 📈 Progress Tracker

| Day | Topic | Key Concepts | Journal Link |
|-----|-------|--------------|--------------|
| 01 | FASTQ Format & QC | Phred scores, 4-line rule, Q20/Q30 thresholds | [Day 1](journal/2026-12-05-fastq-internals.md) |
| 02 | SAM/BAM & Alignment | BWA-MEM, SAM flags, CIGAR, `samtools` | [Day 2](journal/2026-12-06-sam-bam-alignment.md) |
| 03 | Variant Calling & VCF | `bcftools`, paired-end alignment, high-coverage SNP/Indel detection | [Day 3](journal/2026-12-07-vcf-variant-calling.md) |

## 🛠️ Environment & Tools
All analyses are performed using the `ngs` Conda environment defined in `environment.yml`.
- **Data Source:** [Zenodo ERA148528](https://zenodo.org/records/17928685) (High-coverage 30x paired-end exome reads)
- **Reference:** [UCSC hg38 chr22](https://hgdownload.soe.ucsc.edu/goldenPath/hg38/chromosomes/chr22.fa.gz)
- **Tools Used:** `FastQC`, `BWA`, `samtools`, `bcftools`
