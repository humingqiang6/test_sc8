# Generated DataFrame filter script
import pandas as pd

# Sample data
data = {'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'], 'Age': [25, 30, 35, 28, 32, 27], 'City': ['New York', 'Los Angeles', 'Chicago', 'New York', 'Chicago', 'Boston'], 'Salary': [50000, 60000, 70000, 55000, 65000, 52000]}
df = pd.DataFrame(data)

# Filtered data (Age > 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)
