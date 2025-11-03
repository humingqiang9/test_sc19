const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const my_point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    print("Point coordinates: x = {}, y = {}\n", .{ my_point.x, my_point.y });
    
    // Сохраняем точку в файл
    const file_name = "point_data_12345.zig"; // Случайное имя файла
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.writer().print("x = {}\n", .{my_point.x});
    try file.writer().print("y = {}\n", .{my_point.y});
    
    print("Point data saved to file: {}\n", .{file_name});
}