import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(42)
x = np.random.normal(50, 15, 100)
y = 2 * x + np.random.normal(0, 10, 100)

# Create a random filename
random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
plot_filename = f"scatter_plot_{random_string}.png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.6, color='blue')

# Add a trend line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

plt.title("Scatter Plot")
plt.xlabel("X Values")
plt.ylabel("Y Values")
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(plot_filename)
plt.close()

print(f"Scatter plot saved as: {plot_filename}")