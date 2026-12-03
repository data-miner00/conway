const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });

    mod.linkSystemLibrary("ncurses", .{});

    const exe = b.addExecutable(.{
        .name = "conway",
        .root_module = mod,
    });

    const cSourceFiles = [_][]const u8{
        "src/main_ncurses.c",
        "src/life.c",
        "src/pattern/still.c",
        "src/pattern/oscillator.c",
        "src/pattern/spaceship.c",
        "src/pattern/methuselahs.c",
    };

    const cHeaderFiles = [_][]const u8{
        "src/life.h",
        "src/pattern/still.h",
        "src/pattern/oscillator.h",
        "src/pattern/spaceship.h",
        "src/pattern/methuselahs.h",
    };

    const zigFiles = [_][]const u8{"build.zig"};

    mod.addCSourceFiles(.{
        .files = &cSourceFiles,
        .flags = &.{
            "-std=gnu17",
            "-Wall",
            "-Wextra",
            "-Wpedantic",
        },
    });

    b.installArtifact(exe);

    const runCmd = b.addRunArtifact(exe);

    runCmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        runCmd.addArgs(args);
    }

    const runStep = b.step("run", "Run the app");
    runStep.dependOn(&runCmd.step);

    const formatZig = b.addFmt(.{
        .paths = &zigFiles,
        .check = false,
    });

    const formatC = b.addSystemCommand(&.{ "clang-format", "-i" });
    formatC.addArgs(&cSourceFiles);
    formatC.addArgs(&cHeaderFiles);
    const formatStep = b.step("format", "Format the source code");
    formatStep.dependOn(&formatZig.step);
    formatStep.dependOn(&formatC.step);

    const formatZigCheck = b.addFmt(.{
        .paths = &zigFiles,
        .check = true,
    });

    const formatCCheck = b.addSystemCommand(&.{ "clang-format", "--dry-run", "--Werror" });
    formatCCheck.addArgs(&cSourceFiles);
    formatCCheck.addArgs(&cHeaderFiles);
    const formatCheckStep = b.step("format-check", "Check the source code format");
    formatCheckStep.dependOn(&formatZigCheck.step);
    formatCheckStep.dependOn(&formatCCheck.step);
}
