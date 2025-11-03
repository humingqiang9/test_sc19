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

const std = @import("std");
const json = std.json;

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point.init(3.0, 4.0);
    
    // Выводим информацию о точке
    point.print();
    
    // Вычисляем расстояние от начала координат
    std.debug.print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Сохраняем точку в файл в формате JSON
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерируем случайное имя файла
    var buf: [64]u8 = undefined;
    const random_name = try std.fmt.bufPrint(&buf, "point_data_{}.json", .{std.time.timestamp()});
    
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Преобразуем точку в JSON и записываем в файл
    const output = try json.stringifyAlloc(allocator, point, .{});
    defer allocator.free(output);
    
    try file.writeAll(output);
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}