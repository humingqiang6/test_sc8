# This is a Crystal program that demonstrates using the Shard package manager
# To run this program, you would typically:
# 1. Run `shards install` to install dependencies
# 2. Run `crystal run Xk9mP2qR7w.cr` to execute this file
# 3. Or build with `crystal build Xk9mP2qR7w.cr` and run the executable

puts "Hello, Crystal with Shards!"
puts "This program shows how to use the Crystal Shard package manager."

# Example of how you would use a dependency (uncomment when you add actual dependencies)
# require "dependency_name"

# A simple function to demonstrate Crystal syntax
def random_example
  values = ["crystal", "shards", "dependencies", "random"]
  random_value = values.sample
  puts "Random value: #{random_value}"
  random_value
end

# Call the function
random_example

# Demonstrate basic Crystal features
arr = [1, 2, 3, 4, 5]
doubled = arr.map { |x| x * 2 }
puts "Doubled array: #{doubled}"

# Hash example
hash = {"name" => "Crystal", "package_manager" => "Shards"}
puts "Language: #{hash["name"]}, Package Manager: #{hash["package_manager"]}"