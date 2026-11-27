# Install package if needed
install.packages("ggrepel")

# Load libraries
library(ggplot2)
library(ggrepel)

# Read file
deg <- read.delim("C:/Users/HP/Desktop/Project Work-05/GEO/GSE89408RNA-seq data (large cohort 152 RA  28 controls).top.table.tsv")

# Remove NA values
deg <- na.omit(deg)

# Create regulation groups
deg$Regulation <- "Not Significant"

deg$Regulation[deg$log2FoldChange > 1 &
                 deg$padj < 0.05] <- "Upregulated"

deg$Regulation[deg$log2FoldChange < -1 &
                 deg$padj < 0.05] <- "Downregulated"

# Genes to label
genes_to_label <- c("MMP1", "MMP9")

label_data <- deg[deg$Symbol %in% genes_to_label, ]

# Volcano plot
ggplot(deg,
       aes(x = log2FoldChange,
           y = -log10(padj),
           color = Regulation)) +
  
  geom_point(size = 1.5, alpha = 0.7) +
  
  # Highlight MMP1 and MMP9
  geom_point(data = label_data,
             color = "black",
             size = 3) +
  
  # Add labels
  geom_text_repel(data = label_data,
                  aes(label = Symbol),
                  size = 6,
                  fontface = "bold",
                  color = "black",
                  box.padding = 1,
                  point.padding = 0.8,
                  segment.color = "black",
                  max.overlaps = Inf) +
  
  scale_color_manual(values = c(
    "Upregulated" = "red",
    "Downregulated" = "blue",
    "Not Significant" = "grey"
  )) +
  
  geom_vline(xintercept = c(-1, 1),
             linetype = "dashed") +
  
  geom_hline(yintercept = -log10(0.05),
             linetype = "dashed") +
  
  labs(title = "Volcano Plot - GSE89408",
       x = "Log2 Fold Change",
       y = "-Log10 Adjusted P-value") +
  
  theme_minimal(base_size = 14)