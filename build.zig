const std = @import("std");
const ziex = @import("ziex");

pub fn build(b: *std.Build) !void {
    // --- Target and Optimize from `zig build` arguments ---
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // --- Ziex App Executable ---
    const app_exe = b.addExecutable(.{
        .name = "ziex_app",
        .root_module = b.createModule(.{
            .root_source_file = b.path("app/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    const c = b.addTranslateC(.{
        .root_source_file = b.path("./app/root.c"),
        .target = target,
        .optimize = optimize,
        .link_libc = false,
    });
    app_exe.root_module.addImport("c", c.createModule());

    // --- Ziex setup: wires dependencies and adds `zx`/`dev` build steps ---
    _ = try ziex.init(b, app_exe, .{ .cli = .{ .optimize = optimize } });
}
