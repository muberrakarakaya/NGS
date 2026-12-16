# Day 1 — FASTQ Format and Phred Quality Scores

**Date:** 2026-12-05
**Duration:** ~120 min
**Tags:** #fastq #format #phred #quality-control #sra

## What I Learned Today

### 1. FASTQ 4-Line Rule
Every FASTQ record consists of exactly 4 lines:
- **Line 1:** Header (starts with `@`)
- **Line 2:** Sequence (A/T/G/C/N)
- **Line 3:** Separator (`+`)
- **Line 4:** Quality scores (ASCII encoded)

**Critical check:** The length of the sequence (Line 2) and quality string (Line 4) must be identical. Total line count must be divisible by 4.

### 2. Phred Quality Score
- Formula: `Q = -10 * log10(P_error)`
- Encoding: `Q = ASCII(char) - 33` (Phred+33 format)

**Memorized Q-scores:**
| Q-Score | Error Probability | Accuracy | ASCII Char | ASCII Value |
|---------|-------------------|----------|------------|-------------|
| Q0      | 100%              | 0%       | `!`        | 33          |
| Q20     | 1%                | 99%      | `5`        | 53          |
| Q30     | 0.1%              | 99.9%    | `?`        | 63          |
| Q40     | 0.01%             | 99.99%   | `I`        | 73          |

*Reference:* [Illumina Sequencing Quality Scores](https://www.illumina.com/science/technology/next-generation-sequencing/plan-experiments/quality-scores.html)

## Real Data Analysis: SRR390728

- **Data Source:** [ENA Browser - SRR390728](https://www.ebi.ac.uk/ena/browser/view/SRR390728) (NCBI SRA / EBI ENA)
- **Analyzed subset:** First 10,000 reads from R1.
- **Read length:** 36 bp (Old generation Illumina)

**Quality Metrics:**
- **Total reads:** 10,000
- **Total bases:** 360,000
- **Q30 or higher:** 98.8%
- **Q3 bases:** 1.2% (4,320 bases)

**Observation:**
The dataset has exceptional quality (98.8% > Q30). However, the Q3 distribution is highly unusual. I initially hypothesized that all Q3 bases were `N` (unknown bases). I tested this using `awk` and `grep`, which revealed only **343** actual `N` bases in the 10,000 reads. 
Therefore, the 1.2% Q3 bases are a mix of `N`s and genuinely low-quality base calls. This is a known artifact of older Illumina platforms (like GAIIx) where low signal intensity resulted in Q3 assignments.

*Reference for FastQC Q30 thresholds:* [FastQC Documentation - Sequence Quality](https://www.bioinformatics.babraham.ac.uk/projects/fastqc/)

## Open Questions for Tomorrow
- [ ] How are these reads aligned to a reference genome? (BAM/SAM format)
- [ ] What do CIGAR strings mean?
- [ ] How to interpret FLAG and MAPQ values?

## References
1. **FASTQ Format:** Cock, P. J. A., et al. (2010). "The Sanger FASTQ file format for sequences with quality scores, and the Solexa/Illumina FASTQ variants." *Nucleic Acids Research*. [DOI: 10.1093/nar/gkp1137](https://doi.org/10.1093/nar/gkp1137)
2. **Phred Scores:** Ewing, B., & Green, P. (1998). "Base-calling of automated sequencer traces using phred. II. Error probabilities." *Genome Research*. [DOI: 10.1101/gr.8.3.186](https://doi.org/10.1101/gr.8.3.186)
3. **Data Source:** [ENA Accession SRR390728](https://www.ebi.ac.uk/ena/browser/view/SRR390728)

---

## Quality Score Reference (Illumina Official)

The Illumina documentation defines a quality score as:

> **Q = −10 log10(e)**

where **e** is the estimated probability that a base call is incorrect.

| Quality Score | Probability of Incorrect Base Call | Base Call Accuracy |
|---------------|-------------------------------------|---------------------|
| Q10 | 1 in 10 | 90% |
| Q20 | 1 in 100 | 99% |
| Q30 | 1 in 1,000 | 99.9% |

**Key point:** Q30 is considered a **benchmark for quality** in NGS — at this level, virtually all reads are perfect with no errors or ambiguities [Illumina].

**Source:** [Illumina Sequencing Quality Scores](https://www.illumina.com/science/technology/next-generation-sequencing/plan-experiments/quality-scores.html)

**Original Phred papers:**
- Ewing, B., Hillier, L., Wendl, M. C., & Green, P. (1998). Base-calling of automated sequencer traces using Phred. I. Accuracy assessment. *Genome Research*, 8(3), 175–185.
- Ewing, B., & Green, P. (1998). Base-calling of automated sequencer traces using Phred. II. Error probabilities. *Genome Research*, 8(3), 186–194.
