import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
np.random.seed(42)
x = np.random.randn(100)
y = 2 * x + np.random.randn(100) * 0.5

# Generate a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"scatter_plot_{random_string}.png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.6, color='blue')
plt.plot(np.unique(x), np.poly1d(np.polyfit(x, y, 1))(np.unique(x)), color='red', linewidth=2)
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')

# Save the plot with the random filename
plt.savefig(filename)
plt.close()

print(f"Scatter plot saved as: {filename}")