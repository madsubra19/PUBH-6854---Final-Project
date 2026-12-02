# Visualization Script for AMR identified by AMRFinderPlus

#Package Used
library(ggplot2)


# Import of Data
AMR_Data <- read.table(
  snakemake@input[["AMRFinder_Data"]],
  header = TRUE,
  sep = "\t",
  quote = "",
  stringsAsFactors = FALSE
)

AMR_Data <- read.table(snakemake@input[["AMRFinder_Data"]], header = TRUE, sep = "\t", quote = "")
X <- AMR_Data$Element.symbol
Y <- gsub("/", "/\n", AMR_Data$Subclass, fixed = TRUE) # gsub adds a line break after each "/" so long multi-drug names wrap instead of squashing the plot
Z <- gsub("/", "/\n", AMR_Data$Class, fixed = TRUE)

# igure size scales with the number of genes so bars/tiles stay readable
Fig_Width  <- max(7.5, 2.5 + 0.45 * length(X))
Fig_Height <- 7

# Visualization 1: Bar Chart
AMR_Bar <- ggplot(AMR_Data, aes(x = X, fill = Z)) +
  geom_bar(show.legend = TRUE) +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 75, hjust = 1)) +
  labs(title = "AMR Panel of Resistances", x = "Antibiotic Genes", y = "Count of AMR", fill = "Class of Drug")
AMR_Bar

# Saving through determined by the Snakefile
ggsave(snakemake@output[["Bar"]], plot = AMR_Bar, width = Fig_Width, height = Fig_Height)

# Visualization 2: Heat Map
AMR_Heat <- ggplot(AMR_Data, aes(X, Y, fill = Z)) + 
  geom_tile() +
  theme_classic() +
  theme(
    axis.text.x = element_text(angle = 75, hjust = 1)) +
  labs(
    title = "Identified AMR Genes and Corresponding Class Drug Resistance",
    x = "Identified Antibiotic Resistance Genes",
    y = "Subclasses of Drugs",
    fill = "Drug Classes"
  )
AMR_Heat

# Saving through determined by the Snakefile
ggsave(snakemake@output[["Heat_Map"]], plot = AMR_Heat, width = Fig_Width, height = Fig_Height)

# Relocate the Visualization Summary (PDF)
file.rename("Rplots.pdf", snakemake@output[["pdf"]])
