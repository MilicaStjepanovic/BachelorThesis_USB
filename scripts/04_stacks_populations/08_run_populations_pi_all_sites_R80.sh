#!/bin/bash
# Nucleotide diversity (pi) for the four geographic groups (West, Italy, Balkans, East).
# Stacks populations v2.62 without SNP filtering; loci retained if present in >= 80% of individuals (-R 0.80).
# Pi values reported in the thesis (Table 2) were taken from the
# "All positions (variant and fixed)" section of populations.sumstats_summary.tsv.

module load stacks

base=/storage/plzen1/home/m_stjepanovic/reducta_clean/reducta_4pop

populations \
    -P "$base/03_gstacks" \
    -M "$base/15_single_snp/popmap_98_stacks.txt" \
    -O "$base/15_single_snp/10_pi_all_sites_R80" \
    -R 0.80 \
    -t 8
