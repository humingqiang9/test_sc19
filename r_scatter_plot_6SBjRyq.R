# R script to create a scatter plot and save it to a file with a random name

# Generate random data for the scatter plot
set.seed(123)  # for reproducible results
n <- 100  # number of data points
x <- rnorm(n)
y <- rnorm(n)

# Create a random filename for the output image
random_image_name <- tempfile(pattern = "scatter_plot_", tmpdir = "/workspace/", fileext = ".png")

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19,  # solid circles
     col = "blue")

# Save the plot to the random filename
png(random_image_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19, 
     col = "blue")
dev.off()

cat("Scatter plot saved to:", random_image_name, "\n")