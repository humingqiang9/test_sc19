# R script to create a scatter plot and save with a random filename

# Generate sample data
set.seed(123)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)

# Create a data frame
data <- data.frame(x = x, y = y)

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(filename = random_name, width = 800, height = 600)
plot(data$x, data$y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # point size
abline(lm(y ~ x, data = data), col = "red")  # Add regression line
dev.off()

cat("Scatter plot saved as:", random_name, "\n")