const std = @import("std");
var stdout = std.fs.File.stdout().writerStreaming(&.{});
var stdin = std.fs.File.stdin().readerStreaming(&.{});
pub fn main() !void {
    var input_buffer: [1024]u8 = undefined;
    while (true) {
        try stdout.interface.print("$ ", .{});
        // Read bytes into buffer
        const bytes_read = try stdin.read(&input_buffer);
        if (bytes_read == 0) break; // EOF

        // Convert slice to line (trim newline)
        var line = input_buffer[0..bytes_read];
        if (line.len > 0 and line[line.len - 1] == '\n') {
            line = line[0 .. line.len - 1];
        }
        if (std.mem.eql(u8, line, "exit")) break;

        try stdout.interface.print("{s}: command not found \n", .{line});
        try stdout.interface.print("len: {d}\n ", .{line.len});
    }
}
