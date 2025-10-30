# 创建一个矩阵并进行转置操作
println("创建一个3x3矩阵并进行转置操作")

# 创建一个3x3矩阵
matrix = [
    1 2 3;
    4 5 6;
    7 8 9
]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个2x3矩阵作为另一个例子
matrix2 = [
    1 2 3;
    4 5 6
]

println("\n第二个矩阵 (2x3):")
display(matrix2)

# 进行转置操作
transposed_matrix2 = transpose(matrix2)

println("\n转置后的矩阵 (3x2):")
display(transposed_matrix2)

println("\n使用单引号(')操作符进行转置:")
println("原矩阵:")
display(matrix)
println("转置后:")
display(matrix')