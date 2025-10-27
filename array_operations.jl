# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate other basic statistics
function basic_stats(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Length: ", length(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println()
end

# Test the functions with sample arrays
println("Basic Array Operations in Julia")
println("="^35)

# Array of integers
int_array = [1, 2, 3, 4, 5]
basic_stats(int_array)

# Array of floating-point numbers
float_array = [1.5, 2.7, 3.2, 4.8, 5.1]
basic_stats(float_array)

# Array with negative numbers
mixed_array = [-2, 4, -6, 8, -10]
basic_stats(mixed_array)

# Demonstrating operations directly
println("Direct operations:")
println("Sum of [10, 20, 30]: ", sum([10, 20, 30]))
println("Mean of [10, 20, 30]: ", sum([10, 20, 30]) / length([10, 20, 30]))