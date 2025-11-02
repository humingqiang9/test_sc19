# Load a CSV file and print summary statistics
# Read the CSV file (assuming it's in the current directory)
# Replace 'data.csv' with the actual filename you want to load
csv_file <- "data.csv"
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# Print column names
print("Column names:")
print(names(data))

# Print first few rows
print("First 6 rows:")
print(head(data))