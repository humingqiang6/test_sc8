#!/usr/bin/env ruby

# 定义一个数组
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
array.each do |element|
  puts element
end

puts "\n使用块的其他示例："
# 使用each_with_index块遍历数组并打印索引和元素
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end