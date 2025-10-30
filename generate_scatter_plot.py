import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
n = 100
x = np.random.normal(loc=50, scale=15, size=n)
y = 2 * x + np.random.normal(loc=0, scale=10, size=n)  # Linear relationship with noise

# Generate a random filename
random_name = 'scatter_plot_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.png'

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, alpha=0.7, color='blue')
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(random_name, dpi=300, bbox_inches='tight')
plt.close()

print(f"Scatter plot saved as: {random_name}")

# Also create another plot with different random name
random_name2 = 'plot_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6)) + '.png'
plt.figure(figsize=(8, 6))
plt.scatter(x, y, alpha=0.7, color='red')
plt.title('Another Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "b--", alpha=0.8)
plt.grid(True, alpha=0.3)

# Save the second plot
plt.savefig(random_name2, dpi=300, bbox_inches='tight')
plt.close()

print(f"Second scatter plot saved as: {random_name2}")