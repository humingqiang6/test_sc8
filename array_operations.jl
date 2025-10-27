# Julia script for basic array operations

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate mean
array_mean = mean(arr)
println("Mean of array: ", array_mean)

# Additional operations
array_max = maximum(arr)
array_min = minimum(arr)
array_length = length(arr)

println("Maximum value: ", array_max)
println("Minimum value: ", array_min)
println("Length of array: ", array_length)

# Using different array
random_arr = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))