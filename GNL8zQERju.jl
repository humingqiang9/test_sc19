# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Function to demonstrate various array operations
function array_operations_demo()
    # Create a sample array
    sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    println("Sample array: ", sample_array)
    
    # Calculate sum
    total = calculate_sum(sample_array)
    println("Sum of array: ", total)
    
    # Calculate mean
    avg = calculate_mean(sample_array)
    println("Mean of array: ", avg)
    
    # Additional operations
    println("Maximum value: ", maximum(sample_array))
    println("Minimum value: ", minimum(sample_array))
    println("Length of array: ", length(sample_array))
    
    # Create another array to demonstrate more operations
    another_array = [2.5, 4.7, 1.2, 8.9, 5.3]
    println("\nAnother array: ", another_array)
    println("Sum of another array: ", calculate_sum(another_array))
    println("Mean of another array: ", calculate_mean(another_array))
end

# Run the demo
array_operations_demo()