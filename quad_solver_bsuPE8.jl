# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Проверяем, является ли уравнение квадратным
    if a == 0.0
        if b == 0.0
            # Если a и b равны 0, уравнение не имеет решений или имеет бесконечно много решений
            if c == 0.0
                return "Бесконечно много решений"  # 0 = 0
            else
                return "Нет решений"  # c ≠ 0, но 0 = c
            end
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end

    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return [x1, x2]
    end
end

# Пример использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 5x + 6 = 0: ", solve_quadratic(1.0, -5.0, 6.0))
println("x^2 - 2x + 1 = 0: ", solve_quadratic(1.0, -2.0, 1.0))
println("x^2 + 1 = 0: ", solve_quadratic(1.0, 0.0, 1.0))
println("2x + 4 = 0: ", solve_quadratic(0.0, 2.0, 4.0))
println("0x^2 + 0x + 5 = 0: ", solve_quadratic(0.0, 0.0, 5.0))