# Create an array with random elements
arr = [64, 34, 25, 12, 22, 11, 90, 5, 77, 30]

puts "Original array: #{arr}"

# Sort the array
sorted_arr = arr.sort

puts "Sorted array: #{sorted_arr}"

# Generate a random filename
random_filename = "array_output_#{Time.local.to_unix}_#{Random.rand(1000..9999)}.txt"

# Write the sorted array to the file
File.write(random_filename, "Sorted array: #{sorted_arr}\n")

puts "Sorted array saved to file: #{random_filename}"