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
