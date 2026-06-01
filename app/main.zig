const zx = @import("zx");
const c = @import("c");

pub fn main(init: zx.Init) !void {
    zx.log.info("Server - Sum with C: {d}", .{c.sum(3, 5)});
    var app = try zx.App(void).init(init, zx.io(), zx.allocator, .{}, {});
    defer app.deinit();

    try app.start();
}

pub const std_options = zx.std_options;
