# ============================================================
# ADMIXTURE cross-validation error for K = 2-10 (Figure 4)
# Input: reducta_singleSNP_CV_errors.txt, created from the ADMIXTURE logs
#        (scripts/06_pca_admixture/01_run_admixture_reducta_4pop.pbs), e.g.:
#        grep -h "CV error" *.log > reducta_singleSNP_CV_errors.txt
# ============================================================

library(ggplot2)

cv <- read.table(
  "reducta_singleSNP_CV_errors.txt",
  header = FALSE,
  sep = ":",
  stringsAsFactors = FALSE
)

cv$K <- as.numeric(sub(".*K=([0-9]+).*", "\\1", cv$V1))
cv$CV <- as.numeric(trimws(cv$V2))

cv <- cv[order(cv$K), ]

ggplot(cv, aes(x = K, y = CV)) +
  geom_line() +
  geom_point(size = 2) +
  geom_point(
    data = subset(cv, K == 8),
    size = 4
  ) +
  scale_x_continuous(breaks = 2:10) +
  labs(
    title = "ADMIXTURE cross-validation error, best K = 8",
    x = "K",
    y = "CV error"
  ) +
  theme_bw(base_size = 12)

ggsave(
  "FINAL_singleSNP_ADMIXTURE_CV.png",
  width = 8,
  height = 5.5,
  dpi = 300
)

ggsave(
  "FINAL_singleSNP_ADMIXTURE_CV.pdf",
  width = 8,
  height = 5.5
)
