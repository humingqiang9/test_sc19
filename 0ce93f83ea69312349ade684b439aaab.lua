-- Функция для вычисления площади круга
function area_of_circle(radius)
    if radius < 0 then
        return nil, "Радиус не может быть отрицательным"
    end
    return math.pi * radius * radius
end

-- Пример использования
local r = 5
local area, err = area_of_circle(r)
if err then
    print("Ошибка:", err)
else
    print("Площадь круга с радиусом", r, ":", area)
end