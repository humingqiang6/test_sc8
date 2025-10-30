// Zig program demonstrating error handling with union enums
const std = @import("std");

// Define a custom error set
const MyErrors = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
};

// Define a union enum for result type
const Result = union(enum) {
    success: i32,
    error: MyErrors,
};

// Another example with a more complex result type
const ComplexResult = union(enum) {
    value: f64,
    err: MyErrors,
    invalid_input: []const u8, // Additional error detail
};

// Function that returns our custom Result union
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .error = error.OutOfMemory }; // Using a fake error for demonstration
    }
    return Result{ .success = a / b };
}

// Function that returns our ComplexResult union
fn calculateSquareRoot(x: f64) ComplexResult {
    if (x < 0) {
        return ComplexResult{ .invalid_input = "Cannot calculate square root of negative number" };
    }
    
    if (x == 0) {
        return ComplexResult{ .err = MyErrors.OutOfMemory }; // Using a fake error for demonstration
    }
    
    return ComplexResult{ .value = @sqrt(x) };
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Example 1: Using the simple Result union
    const result1 = divide(10, 2);
    try stdout.print("Division result: ", .{});
    
    switch (result1) {
        .success => |value| try stdout.print("Success: {d}\n", .{value}),
        .error => |err| try stdout.print("Error: {any}\n", .{err}),
    }
    
    const result2 = divide(10, 0);
    try stdout.print("Division by zero result: ", .{});
    
    switch (result2) {
        .success => |value| try stdout.print("Success: {d}\n", .{value}),
        .error => |err| try stdout.print("Error: {any}\n", .{err}),
    }
    
    // Example 2: Using the ComplexResult union
    const result3 = calculateSquareRoot(16.0);
    try stdout.print("Square root result: ", .{});
    
    switch (result3) {
        .value => |val| try stdout.print("Value: {d}\n", .{val}),
        .err => |err| try stdout.print("Error: {any}\n", .{err}),
        .invalid_input => |msg| try stdout.print("Invalid input: {s}\n", .{msg}),
    }
    
    const result4 = calculateSquareRoot(-4.0);
    try stdout.print("Negative square root result: ", .{});
    
    switch (result4) {
        .value => |val| try stdout.print("Value: {d}\n", .{val}),
        .err => |err| try stdout.print("Error: {any}\n", .{err}),
        .invalid_input => |msg| try stdout.print("Invalid input: {s}\n", .{msg}),
    }
    
    // Example of using Zig's built-in error union type (different from union enum)
    try stdout.print("\nBuilt-in error union example:\n", .{});
    const builtin_result = performOperation(true) catch |err| {
        try stdout.print("Caught error: {any}\n", .{err});
        return;
    };
    
    try stdout.print("Operation result: {d}\n", .{builtin_result});
}

// Function that returns Zig's built-in error union type
fn performOperation(success: bool) MyErrors!i32 {
    if (!success) {
        return MyErrors.FileNotFound;
    }
    return 42;
}