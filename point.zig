const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Создаем рандомное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    
    var file_name: [16]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    for (&file_name) |*byte| {
        byte.* = chars[random.uintAtMost(usize, chars.len - 1)];
    }
    
    // Добавляем расширение .txt
    const file_name_with_ext = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.txt", .{file_name[0..]});
    defer std.heap.page_allocator.free(file_name_with_ext);
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(file_name_with_ext, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point(x: {}, y: {})", .{ point.x, point.y }));
    
    print("Point saved to file: {s}\n", .{file_name_with_ext});
}