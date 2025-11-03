# Create an array with some elements
array = [64, 34, 25, 12, 22, 11, 90, 5]

puts "Original array: #{array}"

# Sort the array
sorted_array = array.sort

puts "Sorted array: #{sorted_array}"

# Generate a random filename
random_name = (0...8).map { (65 + rand(26)).chr }.join
filename = "#{random_name}.txt"

# Write the sorted array to the file
File.write(filename, sorted_array.join(", "))

puts "Sorted array saved to #{filename}"