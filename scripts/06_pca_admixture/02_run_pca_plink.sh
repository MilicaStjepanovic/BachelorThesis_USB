#!/bin/bash
# Principal component analysis of the filtered single-SNP dataset (PLINK v1.90b7), first 10 PCs.
# Input: output of scripts/04_stacks_populations/09_single_snp_filter_and_plink.sh

module load plink

out=/storage/plzen1/home/m_stjepanovic/reducta_clean/reducta_4pop/15_single_snp

plink \
    --bfile "$out/04_plink/reducta_singleSNP" \
    --allow-extra-chr \
    --pca 10 \
    --out "$out/05_pca/reducta_singleSNP_pca"
