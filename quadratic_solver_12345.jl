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
println("Пример решения квадратного уравнения x^2 - 5x + 6 = 0:")
roots = solve_quadratic(1, -5, 6)
println("Корни: ", roots)