# Filtered DataFrame saved to this file
import pandas as pd

# Original data
data = {'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'], 'Age': [25, 30, 35, 28, 22, 40, 33, 27], 'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'], 'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]}

df = pd.DataFrame(data)

# Filtered data (Age < 30)
filtered_df = df[df['Age'] < 30]

print("Filtered DataFrame (Age < 30):")
print(filtered_df)

# You can modify the filtering criteria as needed
