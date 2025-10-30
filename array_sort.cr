# Crear un array con elementos aleatorios
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

# Ordenar los elementos del array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
require "random"
filename = "sorted_array_#{Random.rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(filename, sorted_array.join(", "))

puts "Array ordenado guardado en: #{filename}"
puts "Contenido: #{sorted_array}"