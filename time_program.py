#!/usr/bin/env python3
import datetime
import random
import string

# Generate a random filename with .cr extension
def random_filename(length=8):
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + '.cr'

# Get current time
current_time = datetime.datetime.now()

# Create Crystal program content
crystal_code = f'''# Crystal program to output current time
puts Time.local.to_s
'''

# Save to random file
filename = random_filename()
filepath = f'/workspace/{filename}'

with open(filepath, 'w') as f:
    f.write(crystal_code)

print(f"Current time: {current_time.strftime('%Y-%m-%d %H:%M:%S')}")
print(f"Crystal program saved to: {filepath}")
