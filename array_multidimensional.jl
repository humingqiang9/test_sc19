# Criar um array multidimensional em Julia
array_multidimensional = rand(3, 4, 2)  # Array 3x4x2 com números aleatórios

println("Array multidimensional criado:")
println(array_multidimensional)
println("Dimensões: ", size(array_multidimensional))

# Salvar em arquivo JLD2 (formato binário do Julia)
using Pkg
if !("JLD2" in keys(Pkg.installed()))
    Pkg.add("JLD2")
end

using JLD2

nome_arquivo = "array_" * string(rand(100000:999999)) * ".jld2"
@save nome_arquivo array_multidimensional

println("\nArray salvo no arquivo: ", nome_arquivo)
