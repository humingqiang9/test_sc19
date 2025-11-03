#!/usr/bin/env ruby

# Create an array with some elements
arr = [64, 34, 25, 12, 22, 11, 90, 5, 77, 30]

puts "Original array: #{arr}"

# Sort the array
sorted_arr = arr.sort

puts "Sorted array: #{sorted_arr}"

# Generate a random filename
random_filename = "sorted_array_#{Time.now.to_i}_#{rand(1000..9999)}.txt"

# Write the sorted array to the file
File.open(random_filename, "w") do |file|
  file.puts "Original array: #{arr}"
  file.puts "Sorted array: #{sorted_arr}"
end

puts "Array sorted and saved to #{random_filename}"