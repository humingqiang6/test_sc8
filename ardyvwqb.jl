# Basic Array Operations in Julia

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array for demonstration
arr2 = [2.5, 3.7, 1.2, 8.9, 4.1]

println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Using functions to perform operations
function calculate_sum_and_mean(array)
    s = sum(array)
    m = mean(array)
    return s, m
end

# Test the function
s, m = calculate_sum_and_mean(arr)
println("\nUsing function - Sum: ", s, ", Mean: ", m)