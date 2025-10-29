function solve_quadratic(a, b, c)
    # Вычисляем дискриминант
    discriminant = b^2 - 4a*c
    
    if discriminant > 0
        # Два различных действительных корня
        root1 = (-b + sqrt(discriminant)) / (2a)
        root2 = (-b - sqrt(discriminant)) / (2a)
        return (root1, root2)
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        root = -b / (2a)
        return (root,)
    else
        # Комплексные корни
        real_part = -b / (2a)
        imaginary_part = sqrt(-discriminant) / (2a)
        root1 = complex(real_part, imaginary_part)
        root2 = complex(real_part, -imaginary_part)
        return (root1, root2)
    end
end

# Пример использования
println("Пример решения квадратного уравнения 2x^2 - 4x + 2 = 0:")
roots = solve_quadratic(2, -4, 2)
println("Корни: ", roots)