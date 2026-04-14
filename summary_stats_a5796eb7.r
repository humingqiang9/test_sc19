# R Script to load CSV and print summary statistics

# Load the CSV file (replace 'data.csv' with your actual file path)
# You can also pass the filename as a command line argument
args <- commandArgs(trailingOnly = TRUE)

if (length(args) >= 1) {
  csv_file <- args[1]
} else {
  csv_file <- "data.csv"  # Default filename
}

# Check if file exists
if (!file.exists(csv_file)) {
  stop(paste("Error: File", csv_file, "not found. Please provide a valid CSV file path."))
}

# Load the CSV file
data <- read.csv(csv_file, stringsAsFactors = FALSE)

# Print basic information
cat("=== Dataset Summary ===\n\n")
cat("File:", csv_file, "\n")
cat("Number of rows:", nrow(data), "\n")
cat("Number of columns:", ncol(data), "\n\n")

# Print column names and types
cat("=== Column Information ===\n\n")
str(data)
cat("\n")

# Print summary statistics
cat("=== Summary Statistics ===\n\n")
print(summary(data))

# Print additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if (any(numeric_cols)) {
  cat("\n=== Detailed Numeric Statistics ===\n\n")
  numeric_data <- data[, numeric_cols, drop = FALSE]
  
  stats_summary <- data.frame(
    Mean = sapply(numeric_data, mean, na.rm = TRUE),
    Median = sapply(numeric_data, median, na.rm = TRUE),
    SD = sapply(numeric_data, sd, na.rm = TRUE),
    Min = sapply(numeric_data, min, na.rm = TRUE),
    Max = sapply(numeric_data, max, na.rm = TRUE),
    Q1 = sapply(numeric_data, quantile, probs = 0.25, na.rm = TRUE),
    Q3 = sapply(numeric_data, quantile, probs = 0.75, na.rm = TRUE)
  )
  
  print(round(stats_summary, 2))
}

cat("\n=== Analysis Complete ===\n")
