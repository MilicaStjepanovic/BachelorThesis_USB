# ============================================================
# Limenitis reducta PCA
# PC1-PC2 and PC1-PC3 with geographic cluster labels (Figure 3)
# Input: reducta_singleSNP_pca.eigenvec (scripts/06_pca_admixture/02_run_pca_plink.sh)
#        locality_98.txt (sample ID, locality; not included in this repository)
# ============================================================

library(ggplot2)
library(patchwork)

# ------------------------------------------------------------
# 1. Read PCA coordinates
# ------------------------------------------------------------

pca <- read.table(
  "reducta_singleSNP_pca.eigenvec",
  header = FALSE,
  stringsAsFactors = FALSE
)

colnames(pca) <- c(
  "FID", "sample",
  paste0("PC", 1:10)
)

# ------------------------------------------------------------
# 2. Read geographic locality information
# ------------------------------------------------------------

loc <- read.table(
  "locality_98.txt",
  header = FALSE,
  stringsAsFactors = FALSE
)

colnames(loc) <- c("sample", "locality")

# ------------------------------------------------------------
# 3. Merge PCA and locality data
# ------------------------------------------------------------

dat <- merge(pca, loc, by = "sample")

print(nrow(dat))

# ------------------------------------------------------------
# 4. Assign four broad populations
# ------------------------------------------------------------

west <- c(
  "Portugal", "SpainE", "SpainW",
  "FranceW", "FranceS", "FranceAlps",
  "FranceAlpsS", "FrancePyr"
)

italy <- c(
  "ItalyN", "ItalyNW", "ItalyNE",
  "ItalyE", "ItalyNC", "ItalyCCCS",
  "ItalyCCS", "ItalyCS", "ItalyS",
  "Sicily", "Elba", "CorsicaN",
  "CorsicaS", "Sardinia"
)

east <- c("Turkey", "Caucasus")

dat$Population <- ifelse(
  dat$locality %in% west, "West",
  ifelse(
    dat$locality %in% italy, "Italy",
    ifelse(dat$locality %in% east, "East", "Balkans")
  )
)

dat$Population <- factor(
  dat$Population,
  levels = c("West", "Italy", "Balkans", "East")
)

print(table(dat$Population))

# ------------------------------------------------------------
# 5. Calculate actual island group centres
# ------------------------------------------------------------

island_dat <- dat[
  dat$locality %in% c(
    "Sicily", "Elba",
    "CorsicaN", "CorsicaS", "Sardinia"
  ),
]

island_centres <- aggregate(
  cbind(PC1, PC2, PC3) ~ locality,
  data = island_dat,
  FUN = mean
)

# Corsica + Sardinia combined centre
cs <- data.frame(
  PC1 = mean(island_centres$PC1[
    island_centres$locality %in%
      c("CorsicaN", "CorsicaS", "Sardinia")
  ]),
  PC2 = mean(island_centres$PC2[
    island_centres$locality %in%
      c("CorsicaN", "CorsicaS", "Sardinia")
  ])
)

# Elba centre
elba <- island_centres[
  island_centres$locality == "Elba",
]

# Print coordinates for verification
print(island_centres)
print(cs)
print(elba)

# ------------------------------------------------------------
# 6. Colours and shapes
# ------------------------------------------------------------

pop_cols <- c(
  West = "#F8766D",
  Italy = "#7CAE00",
  Balkans = "#00BFC4",
  East = "#C77CFF"
)

pop_shapes <- c(
  West = 16,
  Italy = 17,
  Balkans = 15,
  East = 18
)

# ------------------------------------------------------------
# 7. Figure theme
# ------------------------------------------------------------

my_theme <- theme_bw(base_size = 13) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(linewidth = 0.25),
    legend.position = "right",
    legend.title = element_text(face = "bold", size = 12),
    legend.text = element_text(size = 11),
    axis.title = element_text(size = 13),
    axis.text = element_text(size = 11),
    plot.tag = element_text(face = "bold", size = 14),
    plot.margin = margin(8, 15, 8, 8)
  )

# ============================================================
# 8. PANEL A: PC1 vs PC2
# ============================================================

p1 <- ggplot(
  dat,
  aes(
    x = PC1,
    y = PC2,
    colour = Population,
    shape = Population
  )
) +
  
  geom_point(size = 2.7, alpha = 0.9) +
  
  # Caucasus
  annotate(
    "text",
    x = -0.202, y = 0.275,
    label = "Caucasus",
    hjust = 0, size = 3.7
  ) +
  
  # Turkey
  annotate(
    "text",
    x = -0.147, y = 0.375,
    label = "Turkey",
    hjust = 0, size = 3.7
  ) +
  
  # Eastern Rhodopes
  annotate(
    "text",
    x = -0.157, y = 0.155,
    label = "E Rhodopes",
    hjust = 0, size = 3.7
  ) +
  
  # Sicily
  annotate(
    "text",
    x = -0.012, y = 0.080,
    label = "Sicily",
    hjust = 0, size = 3.7
  ) +
  
  # Corsica + Sardinia connecting line
  geom_segment(
    data = cs,
    aes(
      x = 0.035, y = 0.105,
      xend = PC1, yend = PC2
    ),
    inherit.aes = FALSE,
    colour = "black",
    linewidth = 0.4
  ) +
  
  annotate(
    "text",
    x = 0.005, y = 0.115,
    label = "Corsica + Sardinia",
    hjust = 0, size = 3.7
  ) +
  
  # Elba connecting line
  geom_segment(
    data = elba,
    aes(
      x = 0.075, y = -0.065,
      xend = PC1, yend = PC2
    ),
    inherit.aes = FALSE,
    colour = "black",
    linewidth = 0.4
  ) +
  
  annotate(
    "text",
    x = 0.078, y = -0.075,
    label = "Elba",
    hjust = 0, size = 3.7
  ) +
  
  scale_colour_manual(values = pop_cols) +
  scale_shape_manual(values = pop_shapes) +
  
  labs(
    x = "PC1 (26.42%)",
    y = "PC2 (12.29%)",
    colour = "Population",
    shape = "Population"
  ) +
  
  my_theme

# ============================================================
# 9. PANEL B: PC1 vs PC3
# ============================================================

p2 <- ggplot(
  dat,
  aes(
    x = PC1,
    y = PC3,
    colour = Population,
    shape = Population
  )
) +
  
  geom_point(size = 2.7, alpha = 0.9) +
  
  # Caucasus
  annotate(
    "text",
    x = -0.202, y = 0.075,
    label = "Caucasus",
    hjust = 0, size = 3.7
  ) +
  
  # Turkey
  annotate(
    "text",
    x = -0.145, y = 0.045,
    label = "Turkey",
    hjust = 0, size = 3.7
  ) +
  
  # Eastern Rhodopes
  annotate(
    "text",
    x = -0.157, y = -0.035,
    label = "E Rhodopes",
    hjust = 0, size = 3.7
  ) +
  
  # Sicily
  annotate(
    "text",
    x = -0.028, y = -0.125,
    label = "Sicily",
    hjust = 1, size = 3.7
  ) +
  
  # Elba
  annotate(
    "text",
    x = 0.073, y = -0.130,
    label = "Elba",
    hjust = 0, size = 3.7
  ) +
  
  # Corsica + Sardinia
  annotate(
    "text",
    x = 0.086, y = -0.245,
    label = "Corsica + Sardinia",
    hjust = 1, size = 3.7
  ) +
  
  scale_colour_manual(values = pop_cols) +
  scale_shape_manual(values = pop_shapes) +
  
  labs(
    x = "PC1 (26.42%)",
    y = "PC3 (7.81%)",
    colour = "Population",
    shape = "Population"
  ) +
  
  my_theme

# ============================================================
# 10. Combine panels into a compact figure
# ============================================================

final_pca <- p1 / p2 +
  plot_annotation(tag_levels = "A") +
  plot_layout(
    guides = "collect",
    heights = c(1, 1)
  ) &
  theme(
    legend.position = "right",
    legend.box.spacing = unit(0.15, "cm"),
    legend.margin = margin(0, 0, 0, 0),
    plot.margin = margin(3, 3, 3, 3),
    aspect.ratio = 0.55
  )

# Display
final_pca


# ============================================================
# 11. Save compact PNG
# ============================================================

ggsave(
  "PCA_compact.png",
  final_pca,
  width = 7.2,
  height = 8,
  units = "in",
  dpi = 600,
  bg = "white"
)


# ============================================================
# 12. Save compact PDF
# ============================================================

ggsave(
  "PCA_compact.pdf",
  final_pca,
  width = 7.2,
  height = 8,
  units = "in"
)
