# Day 2 — SAM/BAM Format, Read Alignment, and Samtools

**Date:** 2026-12-06
**Duration:** ~120 min
**Tags:** #sam #bam #alignment #bwa #samtools #flagstat

## What I Learned Today

### 1. SAM vs. BAM: Differences and Use Cases
- **SAM (Sequence Alignment/Map):** A human-readable, plain text format. It is great for debugging and viewing data (e.g., using `head`), but it consumes a massive amount of disk space.
- **BAM (Binary Alignment/Map):** The binary, BGZF-compressed equivalent of SAM. It is much smaller in size and significantly faster for computers to process. 
- **BAI (BAM Index):** A companion file to BAM. It acts like an index in a book, allowing tools like `samtools` to quickly jump to specific genomic coordinates without reading the whole file.
*Reference:* [The SAM Format Specification (HTS-Specs)](https://samtools.github.io/hts-specs/SAMv1.pdf)

### 2. Decoding the SAM Format
Every line has 11 mandatory fields. The most important ones for alignment analysis are:
- **FLAG (Field 2):** Bitwise flags. 
  - `0` = Mapped (forward strand)
  - `4` = Unmapped
  - `16` = Mapped (reverse strand)
- **MAPQ (Field 5):** Mapping Quality. A score of `60` means a unique, perfect match. A score of `0` means the read sequence occurs in multiple places in the genome (repetitive region), making its exact location ambiguous.
- **CIGAR (Field 6):** `M` (Match/Mismatch), `I` (Insertion), `D` (Deletion). E.g., `36M` means 36 bases aligned perfectly.

### 3. Alignment with BWA-MEM
We aligned our real SRR390728 R1 reads (10,000 reads) to the human chromosome 22 (hg38) using BWA-MEM.
- **Command:** `bwa mem data/reference/chr22.fa /tmp/real_R1.fastq > /tmp/aligned.sam`
- **Observation:** Because we only provided the R1 file, BWA treated the data as single-end (SE).

## Practical Results (SRR390728 R1 vs. chr22)

**`samtools flagstat` Output Summary:**
- Total reads: 10,000
- Mapped: 160 (1.60%)
- Unmapped: 9,840 (98.40%)

*Interpretation:* 
The 1.60% mapping rate is expected. We aligned whole-transcriptome data (RNA-seq from all chromosomes) strictly to chromosome 22. Most reads naturally do not belong to chr22 and remain unmapped.

**Sample `samtools view` (Mapped Read):**
`SRR390728.1 0 chr22 15938773 0 36M * 0 ...`
*Interpretation:* Mapped to chr22, 36 bases matched. However, MAPQ is `0`, indicating it hit a repetitive region.

## References
1. **SAM/BAM Format:** Li, H., et al. (2009). "The Sequence Alignment/Map format and SAMtools." *Bioinformatics*. [DOI: 10.1093/bioinformatics/btp352](https://doi.org/10.1093/bioinformatics/btp352)
2. **BWA Aligner:** Li, H. (2013). "Aligning sequence reads, clone sequences and assembly contigs with BWA-MEM." *arXiv*. [arXiv:1303.3997](https://arxiv.org/abs/1303.3997)
3. **Data Source:** [ENA Accession SRR390728](https://www.ebi.ac.uk/ena/browser/view/SRR390728)
