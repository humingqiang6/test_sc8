#!/bin/bash

# Create an array with some elements
array=(64 34 25 12 22 11 90 5)

echo "Original array: ${array[@]}"

# Sort the array
sorted_array=($(printf '%s\n' "${array[@]}" | sort -n))

echo "Sorted array: ${sorted_array[@]}"

# Generate a random filename
random_name=$(cat /dev/urandom | tr -dc 'A-Za-z0-9' | head -c 8)
filename="${random_name}.txt"

# Write the sorted array to the file
echo "${sorted_array[@]}" > "$filename"

echo "Sorted array saved to $filename"

# List the created file to confirm
ls -la "$filename"