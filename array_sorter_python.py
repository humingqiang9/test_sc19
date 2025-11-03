#!/usr/bin/env python3

import random
import time

# Create an array with some elements
arr = [64, 34, 25, 12, 22, 11, 90, 5, 77, 30]

print(f"Original array: {arr}")

# Sort the array
sorted_arr = sorted(arr)

print(f"Sorted array: {sorted_arr}")

# Generate a random filename
random_filename = f"sorted_array_{int(time.time())}_{random.randint(1000, 9999)}.txt"

# Write the sorted array to the file
with open(random_filename, "w") as file:
    file.write(f"Original array: {arr}\n")
    file.write(f"Sorted array: {sorted_arr}\n")

print(f"Array sorted and saved to {random_filename}")