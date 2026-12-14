# basically a command runner
.PHONY: build run run-ncurses rn clean test format format-check build-meson run-meson

build: build/Makefile
	cmake --build build -j $(shell nproc)

build/Makefile:
	cmake -S . -B build

run: build
	./build/Conway

run-ncurses: build
	./build/ConwayNcurses

rn: run-ncurses

clean:
	@rm -rf build builddir

test: build
	cd build && ctest --output-on-failure

format:
	find . \( -path ./build -o -path ./builddir \) -prune -o \( -name '*.c' -o -name '*.h' \) -print | xargs clang-format -i

format-check:
	find . \( -path ./build -o -path ./builddir \) -prune -o \( -name '*.c' -o -name '*.h' \) -print | xargs clang-format --dry-run --Werror

builddir/build.ninja:
	meson setup builddir

build-meson: builddir/build.ninja
	meson compile -C builddir

run-meson: build-meson
	./builddir/conway
