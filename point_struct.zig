// Определение структуры точки в Zig
const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

// Пример использования
pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    point.print();
    
    // Сохранение в файл
    const file = std.fs.cwd().createFile("random_point_data.txt", .{}) catch unreachable;
    defer file.close();
    
    const output = std.fmt.allocPrint(std.heap.page_allocator, "{d},{d}", .{ point.x, point.y }) catch unreachable;
    _ = file.writeAll(output) catch unreachable;
}