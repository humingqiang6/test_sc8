# Criar um array multidimensional em Julia
array_multidimensional = Array{Int64, 3}(undef, 3, 4, 2)

# Preencher o array com valores aleatórios
for i in 1:3
    for j in 1:4
        for k in 1:2
            array_multidimensional[i, j, k] = rand(1:100)
        end
    end
end

# Exibir o array
println("Array multidimensional criado:")
println(array_multidimensional)

# Gerar um nome de arquivo aleatório
using Random
using Dates

# Gerar nome aleatório baseado em timestamp e números aleatórios
timestamp = Dates.format(now(), "yyyymmdd_HHMMSS")
random_suffix = rand(UInt32)
filename = "array_$(timestamp)_$(random_suffix).jld2"

println("Salvando array no arquivo: ", filename)

# Usando o formato JLS para salvar o array (não requer pacotes adicionais)
using Serialization

# Salvar o array no arquivo
serialize(filename, array_multidimensional)

println("Array salvo com sucesso no arquivo: ", filename)