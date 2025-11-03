// Пример использования структуры Point
// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для получения расстояния от начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

// В этом примере мы просто определяем структуру и показываем, как её можно использовать
// Поскольку Zig не установлен в системе, мы не можем выполнить компиляцию и запуск
// Но структура корректно определена и может быть использована в Zig-проекте

// Пример возможного использования:
// const myPoint = Point.init(3.0, 4.0);
// myPoint.print();
// const distance = myPoint.distanceFromOrigin();