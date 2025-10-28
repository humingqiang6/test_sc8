import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'Los Angeles', 'Chicago', 'New York', 'Chicago', 'Boston'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print()

# Filter the DataFrame - for example, people older than 28
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
print()

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create content to save
script_content = f'''# Generated DataFrame filter script
import pandas as pd

# Sample data
data = {data}
df = pd.DataFrame(data)

# Filtered data (Age > 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
'''

# Write the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Filtered DataFrame saved to: {random_filename}")