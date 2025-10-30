# R script to create a scatter plot and save it with a random filename

# Generate sample data
set.seed(123)  # For reproducible results
n <- 100
x <- rnorm(n, mean = 50, sd = 15)
y <- 2 * x + rnorm(n, mean = 0, sd = 10)  # Linear relationship with noise

# Create a data frame
df <- data.frame(x = x, y = y)

# Create a random filename using current time for uniqueness
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)  # Open PNG device
plot(df$x, df$y, main = "Scatter Plot", xlab = "X Values", ylab = "Y Values", 
     col = "blue", pch = 16, cex = 0.8)
# Add a trend line
abline(lm(y ~ x, data = df), col = "red", lwd = 2)
dev.off()  # Close the PNG device

# Print confirmation
cat("Scatter plot saved as:", random_name, "\n")

# Alternative using ggplot2 (uncomment if ggplot2 is available)
# 
# if(require(ggplot2)) {
#   random_name2 <- paste0("ggplot_scatter_", sample(1000:9999, 1), ".png")
#   
#   p <- ggplot(df, aes(x = x, y = y)) +
#     geom_point(color = "blue", size = 2, alpha = 0.7) +
#     geom_smooth(method = "lm", se = TRUE, color = "red") +
#     labs(title = "Scatter Plot", x = "X Values", y = "Y Values") +
#     theme_minimal()
#   
#   ggsave(random_name2, plot = p, width = 8, height = 6, dpi = 300)
#   cat("GGPlot scatter plot saved as:", random_name2, "\n")
# }