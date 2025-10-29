# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current directory)
# Replace 'data.csv' with your actual file name
data <- read.csv("data.csv")

# Print the structure of the dataset
str(data)

# Print summary statistics
summary(data)

# Print first few rows
head(data)