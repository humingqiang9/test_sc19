# Crear una lista de números
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filtrar los números pares
even_numbers = Enum.filter(numbers, fn x -> rem(x, 2) == 0 end)

# Mapear para obtener el cuadrado de cada número par
squared_evens = Enum.map(even_numbers, fn x -> x * x end)

# Mostrar resultados
IO.puts("Lista original: #{inspect(numbers)}")
IO.puts("Números pares: #{inspect(even_numbers)}")
IO.puts("Cuadrado de números pares: #{inspect(squared_evens)}")

# Filtrar números mayores a 10
filtered_by_condition = Enum.filter(numbers, fn x -> x > 10 end)
IO.puts("Números mayores a 10: #{inspect(filtered_by_condition)}")

# Mapear para duplicar cada número
doubled_numbers = Enum.map(numbers, fn x -> x * 2 end)
IO.puts("Números duplicados: #{inspect(doubled_numbers)}")