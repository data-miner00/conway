const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const logicFiles = [_][]const u8{
        "src/life.c",
        "src/pattern/still.c",
        "src/pattern/oscillator.c",
        "src/pattern/spaceship.c",
        "src/pattern/methuselahs.c",
    };

    const frontendFiles = [_][]const u8{
        "src/main.c",
        "src/main_ncurses.c",
    };

    const cHeaderFiles = [_][]const u8{
        "src/life.h",
        "src/pattern/still.h",
        "src/pattern/oscillator.h",
        "src/pattern/spaceship.h",
        "src/pattern/methuselahs.h",
    };

    const zigFiles = [_][]const u8{"build.zig"};

    const cFlags = [_][]const u8 {
        "-std=gnu17",
        "-Wall",
        "-Wextra",
        "-Wpedantic",
    };

    // ncurses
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

    mod.addCSourceFiles(.{
        .files = &logicFiles,
        .flags = &cFlags
    });

    mod.addCSourceFile(.{
        .file = b.path("src/main_ncurses.c"),
        .flags = &cFlags
    });

    b.installArtifact(exe);

    const runCmd = b.addRunArtifact(exe);

    runCmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        runCmd.addArgs(args);
    }

    const runStep = b.step("run", "Run the app");
    runStep.dependOn(&runCmd.step);

    // CLI
    const cliMod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });

    const cliExe = b.addExecutable(.{
        .name = "conway-cli",
        .root_module = cliMod,
    });

    cliMod.addCSourceFiles(.{
        .files = &logicFiles,
        .flags = &cFlags
    });

    cliMod.addCSourceFile(.{
        .file = b.path("src/main.c"),
        .flags = &cFlags
    });

    b.installArtifact(cliExe);

    const runCliCmd = b.addRunArtifact(cliExe);

    runCliCmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        runCliCmd.addArgs(args);
    }

    const runCliStep = b.step("run-cli", "Run the CLI app");
    runCliStep.dependOn(&runCliCmd.step);

    // Testing, compile with gcc as zig does not support ASAN yet
    const testFiles = [_][]const u8{
        "tests/test_life.c",
        "tests/test_step.c",
        "tests/test_random.c",
    };

    const testStep = b.step("test", "Run tests");

    for (testFiles) |testFile| {
        const name = std.fs.path.stem(testFile);

        const compileTest = b.addSystemCommand(&.{
            "gcc",
            "-std=gnu17",
            "-Wall",
            "-Wextra",
            "-Wpedantic",
            "-g",
            "-fsanitize=address,undefined",
            "-fno-sanitize-recover=all",
        });
        compileTest.setName(b.fmt("compile {s}", .{name}));
        compileTest.addPrefixedDirectoryArg("-I", b.path("src"));
        compileTest.addFileArg(b.path(testFile));
        for (logicFiles) |logicFile| {
            compileTest.addFileArg(b.path(logicFile));
        }

        for (cHeaderFiles) |headerFile| {
            compileTest.addFileInput(b.path(headerFile));
        }
        compileTest.addArg("-o");
        const testExe = compileTest.addOutputFileArg(name);

        const runTest = std.Build.Step.Run.create(b, b.fmt("run {s}", .{name}));
        runTest.addFileArg(testExe);
        runTest.expectExitCode(0);
        testStep.dependOn(&runTest.step);
    }

    // Formatting
    const formatZig = b.addFmt(.{
        .paths = &zigFiles,
        .check = false,
    });

    const cSourceFiles = logicFiles ++ frontendFiles;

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
