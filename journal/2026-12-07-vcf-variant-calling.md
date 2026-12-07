# Day 3 — Variant Calling and VCF Format

**Date:** 2026-12-07
**Duration:** ~120 min
**Tags:** #variant-calling #vcf #bcftools #snp #indel #coverage

## What I Learned Today

### 1. VCF vs. BCF Format
- **VCF (Variant Call Format):** A text-based format for storing gene sequence variations. Human-readable.
- **BCF (Binary VCF):** The binary equivalent of VCF. Compressed, smaller, and computationally faster. Used as an intermediate step.
- **Indexing:** Just like BAM files, VCF/BCF files need an index (`.csi` or `.tbi`) for fast querying.

*Reference:* [The VCF Specification (HTS-Specs)](https://samtools.github.io/hts-specs/VCFv4.2.pdf)

### 2. The Importance of Coverage (Depth)
In my first attempt (using SRR390728), I only had 160 mapped reads for chr22. This resulted in no reliable variants.
- **Lesson Learned:** Variant calling requires **high coverage** (ideally 30x). Low coverage results in false negatives and false positives.
- **New Dataset:** We switched to a subsampled exome dataset (ERA148528) to demonstrate a proper pipeline.

### 3. The Mapping Rate Mystery (Exome vs. Single Chromosome)
At first glance, a mapping rate of 2.82% seems "bad". However, this is mathematically expected!
- **Why?** The data is Whole Exome Sequencing (WES), which covers only ~1-2% of the genome. We aligned it strictly to chromosome 22 (which is ~1.5% of the genome). Therefore, ~2.8% is the biologically correct mapping rate for this specific comparison. If we mapped to the full hg38 genome, the rate would be >95%.

### 4. The Variant Calling Pipeline
- **`bcftools mpileup`:** Calculates the likelihood of variants at each position based on read depth and base quality.
- **`bcftools call -mv`:** Makes the final call, outputting only variants (`-v`) and allowing multiallelic sites (`-m`).
- **`bcftools view -i 'QUAL>=20'`:** Filters out low-confidence noise.

## Practical Results (ERA148528 vs. chr22)

**`samtools flagstat` Summary:**
- Total reads: 90,665
- Mapped: 2,558 (2.82%)
- Properly paired: 2,194 (2.42%)
- *Observation:* The BWA insert size log showed a mean of 206 bp, confirming successful paired-end alignment.

**`bcftools stats` Summary:**
- Total records: 6
- SNPs: 5
- Indels: 1
- *Observation:* High-coverage data allowed us to confidently call actual genetic variants. 

## References
1. **VCF Format:** Danecek, P., et al. (2011). "The variant call format and VCFtools." *Bioinformatics*. [DOI: 10.1093/bioinformatics/btr330](https://doi.org/10.1093/bioinformatics/btr330)
2. **Bcftools:** Li, H. (2011). "A statistical framework for SNP calling..." *Bioinformatics*. [DOI: 10.1093/bioinformatics/btr509](https://doi.org/10.1093/bioinformatics/btr509)
3. **Data Source:** [Zenodo ERA148528](https://zenodo.org/records/17928685)
