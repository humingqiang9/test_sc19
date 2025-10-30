# R script to create a scatter plot and save it with a random filename

# Load required library (ggplot2 for better visualization, though base R works too)
if (!require(ggplot2)) {
  install.packages("ggplot2", quiet = TRUE)
  library(ggplot2)
}

# Generate sample data
set.seed(123)  # For reproducible results
n <- 100
x <- rnorm(n, mean = 50, sd = 15)
y <- 2 * x + rnorm(n, mean = 0, sd = 10)  # Linear relationship with noise

# Create a data frame
df <- data.frame(x = x, y = y)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot using ggplot2
p <- ggplot(df, aes(x = x, y = y)) +
  geom_point(color = "blue", size = 2, alpha = 0.7) +
  labs(title = "Scatter Plot", x = "X Values", y = "Y Values") +
  theme_minimal()

# Save the plot with the random filename
ggsave(random_name, plot = p, width = 8, height = 6, dpi = 300)

# Print confirmation
cat("Scatter plot saved as:", random_name, "\n")

# Optionally, also create a base R plot and save it
random_name_base <- paste0("base_scatter_plot_", sample(1000:9999, 1), ".png")
png(random_name_base, width = 800, height = 600)
plot(df$x, df$y, main = "Scatter Plot (Base R)", xlab = "X Values", ylab = "Y Values", 
     col = "red", pch = 16, cex = 0.8)
abline(lm(y ~ x, data = df), col = "blue", lwd = 2)
dev.off()

cat("Base R scatter plot saved as:", random_name_base, "\n")