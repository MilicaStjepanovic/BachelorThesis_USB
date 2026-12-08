#!/bin/bash
# Population-genomic SNP dataset for the 98 L. reducta individuals:
#  1) Stacks populations v2.62: export VCF/PLINK keeping one SNP per RAD locus (--write-single-snp)
#  2) VCFtools v0.1.17: keep sites genotyped in >= 80% of individuals (--max-missing 0.8) and MAF >= 0.05
#  3) PLINK v1.90b7: convert the filtered VCF to binary PLINK format (input for PCA and ADMIXTURE)

module load stacks
module load vcftools
module load plink

base=/storage/plzen1/home/m_stjepanovic/reducta_clean/reducta_4pop
out=$base/15_single_snp

# 1) one SNP per RAD locus
populations \
    -P "$base/03_gstacks" \
    -M "$out/popmap_98_stacks.txt" \
    --vcf --plink --write-single-snp \
    -O "$out/01_populations" \
    -t 8

# 2) missing-data and minor allele frequency filters
vcftools \
    --vcf "$out/01_populations/populations.snps.vcf" \
    --max-missing 0.8 \
    --maf 0.05 \
    --recode --recode-INFO-all \
    --out "$out/02_vcf/reducta_98_singleSNP_missing08_maf005"

# 3) convert to PLINK binary format
plink \
    --vcf "$out/02_vcf/reducta_98_singleSNP_missing08_maf005.recode.vcf" \
    --double-id \
    --allow-extra-chr \
    --make-bed \
    --out "$out/04_plink/reducta_singleSNP"
