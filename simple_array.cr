# Create an array with some elements
arr = [64, 34, 25, 12, 22, 11, 90, 5, 77, 30]

# Sort the array
sorted_arr = arr.sort

# Generate a random filename using current time and a random number
random_filename = "sorted_array_#{Time.local.to_unix}_#{Random.rand(1000..9999)}.txt"

# Write the sorted array to the file
File.open(random_filename, "w") do |file|
  file.puts "Original array: #{arr}"
  file.puts "Sorted array: #{sorted_arr}"
end

puts "Array sorted and saved to #{random_filename}"