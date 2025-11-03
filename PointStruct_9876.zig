// Определение структуры точки
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    fn display(self: Point) void {
        const std = @import("std");
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

// Экземпляр структуры точки
const myPoint = Point{ .x = 42.5, .y = 37.8 };