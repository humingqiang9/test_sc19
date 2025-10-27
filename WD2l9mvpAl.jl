# Basic Array Operations in Julia

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function basic_stats(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Length: ", length(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println("Standard deviation: ", std(arr))
    println()
end

# Example usage with different arrays
using Statistics

println("Basic Array Operations in Julia")
println("="^30)

# Test with integer array
int_array = [1, 2, 3, 4, 5]
basic_stats(int_array)

# Test with floating point array
float_array = [1.5, 2.7, 3.2, 4.8, 5.1]
basic_stats(float_array)

# Test with a larger array
large_array = rand(1:100, 10)  # 10 random integers between 1 and 100
basic_stats(large_array)

# Test with negative numbers
mixed_array = [-5, -2, 0, 3, 7, -1]
basic_stats(mixed_array)