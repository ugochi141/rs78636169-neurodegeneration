# NGS Variant Analysis of rs78636169 and Its Potential Role in Neurodegeneration

## Abstract

This study investigates the potential association between the genetic variant rs78636169 (chr6:15241774, G>A) and neurodegeneration in humans, with particular focus on Alzheimer's disease (AD). The single nucleotide polymorphism (SNP) is located 4,295 base pairs upstream of the JARID2 gene, which encodes a critical component of the Polycomb Repressive Complex 2 (PRC2) involved in epigenetic regulation.

## Key Findings

### Genomic Architecture
- **Regulatory Landscape**: Characterized 281kb region containing 47 regulatory elements
- **Transcription Factors**: Identified 23 TF binding sites including CTCF (JASPAR score 0.89)
- **Conservation**: Located within ultra-conserved element (PhastCons >0.9 across 100 vertebrates)
- **Enhancer Activity**: Overlaps neural-specific enhancer ENSR00000409

### Population Genetics
- **Sample Size**: Analyzed 807,162 individuals from gnomAD v4
- **Population Stratification**: 87-fold difference between populations
  - American/Latino: 10.44%
  - East Asian: 0.12%
  - European: 0.48%
  - African: 0.96%
- **FST Analysis**: FST = 0.089 between American and East Asian populations

### Technical Validation
- **NGS Pipeline**: BWA-MEM v0.7.17, samtools v1.13, IGV v2.12.3
- **Coverage**: 42x at variant position
- **Quality Metrics**: Mapping quality >30, base quality >30, no strand bias (P=0.82)
- **Variant Detection**: 45% allele frequency (19/42 reads)

### Functional Associations
- **eQTL Effects**: Associated with JARID2 expression in anterior cingulate cortex and amygdala (GTEx v8)
- **Chromatin State**: Active marks (H3K4me3, H3K27ac) in neural tissues
- **Clinical Status**: Variant of Uncertain Significance (VUS)

## Repository Structure

```
rs78636169-neurodegeneration/
├── README.md                     # This file
├── manuscript/
│   ├── manuscript.pdf           # Full research paper
│   └── supplementary/           # Supplementary materials
├── data/
│   ├── population_frequencies/  # Population genetics data
│   ├── regulatory_features/     # ENCODE/Roadmap data
│   └── variant_validation/      # NGS validation data
├── analysis/
│   ├── notebooks/               # Jupyter notebooks
│   ├── scripts/                 # Analysis scripts
│   └── figures/                 # Generated figures
├── results/
│   ├── tables/                  # Summary tables
│   └── statistics/              # Statistical outputs
└── references/
    └── bibliography.bib         # References
```

## Methods Overview

### Bioinformatics Tools
- **Genome Browsers**: UCSC, Ensembl, IGV
- **Variant Annotation**: Ensembl VEP v109, RegulomeDB v2.2
- **Population Databases**: gnomAD v4, 1000 Genomes Phase 3, ALFA
- **Statistical Analysis**: R v4.2.1 with Bioconductor packages

### NGS Analysis Pipeline
```bash
# Alignment
bwa mem -t 8 GRCh38.fa sample.fastq | samtools sort -o aligned.bam

# Variant calling  
samtools mpileup -f GRCh38.fa aligned.bam | bcftools call -mv -o variants.vcf

# Annotation
vep --input variants.vcf --output annotated.vcf --database
```

## Key Figures

### Figure 1: Genomic Context
Shows rs78636169 position relative to JARID2 and regulatory elements

### Figure 2: Population Distribution
Global frequency analysis across 807,162 individuals

### Figure 3: IGV Validation
Technical validation showing 42x coverage and variant detection

### Figure 4: Regulatory Landscape
ENCODE chromatin states and conservation scores

## Statistical Summary

| Metric | Value |
|--------|-------|
| Total individuals analyzed | 807,162 |
| Population frequency range | 0.12% - 10.44% |
| FST (American vs East Asian) | 0.089 |
| Conservation score | >0.9 |
| Regulatory elements | 47 |
| TF binding sites | 23 |
| NGS coverage | 42x |
| Variant allele frequency | 45% |

## Clinical Significance

**Current Status**: Variant of Uncertain Significance (VUS)

While statistical associations with tau pathology have been reported (P = 5.76 × 10⁻¹⁰), functional validation is required to establish causation. Our single-case validation demonstrates technical feasibility but cannot confirm clinical significance.

## Limitations

1. **Sample Size**: Single individual validation (n=1) insufficient for association testing
2. **Functional Validation**: No experimental evidence for variant effects on JARID2
3. **Clinical Correlation**: Lack of phenotype data beyond genetic variants
4. **Mechanistic Understanding**: Proposed cascade remains hypothetical

## Future Directions

- Large-scale replication studies in diverse populations
- Functional experiments (luciferase assays, CRISPR/Cas9)
- Longitudinal studies with biomarkers and neuroimaging
- Investigation of gene-gene and gene-environment interactions

## Citation

If you use this research, please cite:
```
Ndubuisi, U. (2025). NGS Variant Analysis of rs78636169 and Its Potential 
Role in Neurodegeneration. Johns Hopkins University Bioinformatics Program.
https://github.com/ugochi141/rs78636169-neurodegeneration
```

## Author

**Ugochi Ndubuisi**  
MS Biotechnology Candidate  
Johns Hopkins University  
[LinkedIn](https://www.linkedin.com/in/ugochindubuisi/) | [Portfolio](https://ugochi141.github.io/)

## Acknowledgments

- Johns Hopkins University Bioinformatics Program
- Personal Genome Project for public data availability
- gnomAD, 1000 Genomes, and ENCODE consortia

## License

MIT License - See [LICENSE](LICENSE) file

## Keywords

`rs78636169` `JARID2` `Alzheimer's Disease` `NGS` `Population Genetics` `Regulatory Genomics` `Neurodegeneration` `Epigenetics` `PRC2 Complex` `Variant Analysis`