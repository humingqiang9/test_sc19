# generate_sorted_array.cr
# Creates an array, sorts it, and saves it to a file with a random name

# Create an array with some integers
array = [5, 2, 8, 1, 9, 3]

# Sort the array in ascending order
sorted_array = array.sort

# Generate a random filename
random_filename = "sorted_array_#{rand(1000000)}.txt"

# Write the sorted array to the file
File.write(random_filename, sorted_array.join(", "))

puts "Sorted array saved to #{random_filename}: #{sorted_array}"