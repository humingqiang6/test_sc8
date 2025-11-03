# Create a multidimensional array in Julia
using Random

# Create a 3D array (4x3x2)
array_3d = Array{Float64, 3}(undef, 4, 3, 2)

# Fill the array with random values
for i in 1:4
    for j in 1:3
        for k in 1:2
            array_3d[i, j, k] = rand()
        end
    end
end

# Print the array to verify
println("3D Array:")
display(array_3d)

# Generate a random filename
random_name = join(rand('a':'z', 10), "") * ".bin"

# Save the array to a file with the random name using built-in serialize
using Serialization
serialize(random_name, array_3d)

println("\nArray saved to file: ", random_name)