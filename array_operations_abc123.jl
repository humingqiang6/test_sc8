# Julia script for basic array operations

using Statistics

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional operations
array_length = length(arr)
println("Length of array: ", array_length)

array_max = maximum(arr)
println("Maximum value: ", array_max)

array_min = minimum(arr)
println("Minimum value: ", array_min)

# Calculate sum and mean for a different array
arr2 = [2.5, 4.7, 6.1, 8.3, 10.9]
println("\nSecond array: ", arr2)

sum_arr2 = sum(arr2)
println("Sum of second array: ", sum_arr2)

mean_arr2 = mean(arr2)
println("Mean of second array: ", mean_arr2)