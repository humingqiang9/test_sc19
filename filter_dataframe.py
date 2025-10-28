import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., people with age less than 30)
filtered_df = df[df['Age'] < 30]

print("\nFiltered DataFrame (Age < 30):")
print(filtered_df)

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create content to save to the random file
file_content = f"""# Filtered DataFrame saved to this file
import pandas as pd

# Original data
data = {data}

df = pd.DataFrame(data)

# Filtered data (Age < 30)
filtered_df = df[df['Age'] < 30]

print("Filtered DataFrame (Age < 30):")
print(filtered_df)

# You can modify the filtering criteria as needed
"""

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"\nFiltered DataFrame code saved to: {random_filename}")