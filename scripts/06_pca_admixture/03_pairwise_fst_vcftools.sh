#!/bin/bash
# Pairwise Weir & Cockerham (1984) FST between the four geographic groups (VCFtools v0.1.17),
# using the filtered single-SNP dataset. pop_files/<Group>.txt list the sample IDs of each group.
# The weighted FST reported in the thesis (Table 1) is printed in each <pair>.log
# ("Weir and Cockerham weighted Fst estimate").

module load vcftools

out=/storage/plzen1/home/m_stjepanovic/reducta_clean/reducta_4pop/15_single_snp
vcf=$out/02_vcf/reducta_98_singleSNP_missing08_maf005.recode.vcf
pops=$out/08_fst/pop_files

for pair in West_Italy West_Balkans West_East Italy_Balkans Italy_East Balkans_East; do
    p1=${pair%_*}
    p2=${pair#*_}
    vcftools \
        --vcf "$vcf" \
        --keep "$pops/$p1.txt" --keep "$pops/$p2.txt" \
        --weir-fst-pop "$pops/$p1.txt" \
        --weir-fst-pop "$pops/$p2.txt" \
        --out "$out/08_fst/$pair"
done

grep -H "weighted Fst estimate" "$out"/08_fst/*.log
