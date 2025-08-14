#!/bin/bash
#########################################
# rs78636169 Variant Analysis Pipeline
# Author: Ugochi Ndubuisi
# Johns Hopkins University - Summer 2025
#########################################

set -e

# Configuration
REFERENCE="GRCh38.fa"
VARIANT_POS="chr6:15241774"
MIN_COVERAGE=20
MIN_QUALITY=30

echo "========================================="
echo "rs78636169 Neurodegeneration Analysis"
echo "========================================="

# Step 1: Validate variant presence
echo "[$(date)] Validating rs78636169 presence..."
samtools view -b input.bam chr6:15241774-15241774 | \
    samtools mpileup -f $REFERENCE - | \
    awk -v min_cov=$MIN_COVERAGE '$4 >= min_cov'

# Step 2: Calculate allele frequencies
echo "[$(date)] Calculating allele frequencies..."
bcftools query -f '%CHROM\t%POS\t%REF\t%ALT\t%AF\n' variants.vcf | \
    grep "15241774"

# Step 3: Annotate with VEP
echo "[$(date)] Running Variant Effect Predictor..."
vep --input_file variants.vcf \
    --output_file annotated.vcf \
    --format vcf \
    --species homo_sapiens \
    --assembly GRCh38 \
    --regulatory \
    --nearest symbol \
    --distance 5000

# Step 4: Population frequency analysis
echo "[$(date)] Analyzing population frequencies..."
python3 population_analysis.py \
    --variant rs78636169 \
    --databases gnomad,1000g,alfa \
    --output population_freq.csv

# Step 5: Conservation analysis
echo "[$(date)] Checking conservation scores..."
bigWigAverageOverBed phastCons100way.bw \
    <(echo -e "chr6\t15241774\t15241775") \
    conservation_score.txt

# Step 6: Generate report
echo "[$(date)] Generating analysis report..."
Rscript generate_report.R \
    --variant rs78636169 \
    --coverage $(samtools depth -r chr6:15241774-15241774 input.bam | cut -f3) \
    --output rs78636169_report.html

echo "========================================="
echo "Analysis complete!"
echo "Results: rs78636169_report.html"
echo "========================================="