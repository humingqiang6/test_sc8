const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var seed: u64 = @truncate(@as(u128, @bitCast(std.time.milliTimestamp())));
    var prng = std.rand.DefaultPrng.init(seed);
    const random = prng.random();
    
    const random_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{d}.txt", .{random.int(u32)});
    defer std.heap.page_allocator.free(random_name);
    
    // Сохраняем информацию о точке в файл
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates: x={d}, y={d}", .{ point.x, point.y }));
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}