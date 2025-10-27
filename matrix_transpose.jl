# Julia代码：创建矩阵并进行转置操作

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 对矩阵进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个随机矩阵示例
random_matrix = rand(3, 4)
println("\n随机矩阵:")
display(random_matrix)

# 转置随机矩阵
random_transposed = transpose(random_matrix)
println("\n转置后的随机矩阵:")
display(random_transposed)

# 使用 ' operator作为transpose的简写
println("\n使用 ' 运算符进行转置:")
println("原矩阵:")
A = [1 2; 3 4]
display(A)
println("转置后:")
display(A')