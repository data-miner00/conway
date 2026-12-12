#include "methuselahs.h"
#include "../life.h"
#include <stdlib.h>

void random_rpentomino(Grid *grid, int count) {
    for (int i = 0; i < count; i++) {
        int x = rand() % grid->width;
        int y = rand() % grid->height;
        specific_rpentomino(grid, x, y);
    }
}

void specific_rpentomino(Grid *grid, int x, int y) {
    if (grid->width < 3 || grid->height < 3) {
        return;
    }

    grid_set(grid, x + 1, y + 0, true);
    grid_set(grid, x + 2, y + 0, true);
    grid_set(grid, x + 0, y + 1, true);
    grid_set(grid, x + 1, y + 1, true);
    grid_set(grid, x + 1, y + 2, true);
}

void random_diehard(Grid *grid, int count) {
    for (int i = 0; i < count; i++) {
        int x = rand() % grid->width;
        int y = rand() % grid->height;
        specific_diehard(grid, x, y);
    }
}

void specific_diehard(Grid *grid, int x, int y) {
    if (grid->width < 8 || grid->height < 3) {
        return;
    }

    grid_set(grid, x + 0, y + 1, true);
    grid_set(grid, x + 1, y + 1, true);
    grid_set(grid, x + 1, y + 2, true);

    grid_set(grid, x + 6, y + 0, true);
    grid_set(grid, x + 5, y + 2, true);
    grid_set(grid, x + 6, y + 2, true);
    grid_set(grid, x + 7, y + 2, true);
}

void random_acorn(Grid *grid, int count) {
    for (int i = 0; i < count; i++) {
        int x = rand() % (grid->width - 6);
        int y = rand() % (grid->height - 2);
        specific_acorn(grid, x, y);
    }
}

void specific_acorn(Grid *grid, int x, int y) {
    if (grid->width < 7 || grid->height < 3) {
        return;
    }

    grid_set(grid, x + 1, y + 0, true);

    grid_set(grid, x + 3, y + 1, true);

    grid_set(grid, x + 0, y + 2, true);
    grid_set(grid, x + 1, y + 2, true);
    grid_set(grid, x + 4, y + 2, true);
    grid_set(grid, x + 5, y + 2, true);
    grid_set(grid, x + 6, y + 2, true);
}

void random_bheptomino(Grid *grid, int count) {
    for (int i = 0; i < count; i++) {
        int x = rand() % (grid->width - 5);
        int y = rand() % (grid->height - 4);
        specific_bheptomino(grid, x, y);
    }
}

void specific_bheptomino(Grid *grid, int x, int y) {
    if (grid->width < 4 || grid->height < 3) {
        return;
    }

    grid_set(grid, x + 1, y + 0, true);
    grid_set(grid, x + 2, y + 0, true);
    grid_set(grid, x + 3, y + 0, true);
    grid_set(grid, x + 0, y + 1, true);
    grid_set(grid, x + 1, y + 1, true);
    grid_set(grid, x + 2, y + 1, true);
    grid_set(grid, x + 1, y + 2, true);
}

void random_herschel(Grid *grid, int count) {
    for (int i = 0; i < count; i++) {
        int x = rand() % (grid->width - 4);
        int y = rand() % (grid->height - 5);
        specific_herschel(grid, x, y);
    }
}

void specific_herschel(Grid *grid, int x, int y) {
    if (grid->width < 3 || grid->height < 4) {
        return;
    }

    grid_set(grid, x + 0, y + 0, true);
    grid_set(grid, x + 0, y + 1, true);
    grid_set(grid, x + 0, y + 2, true);
    grid_set(grid, x + 1, y + 1, true);
    grid_set(grid, x + 2, y + 1, true);
    grid_set(grid, x + 2, y + 2, true);
    grid_set(grid, x + 2, y + 3, true);
}
