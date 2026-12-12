#ifndef METHUSELAHS_H
#define METHUSELAHS_H
#include "../life.h"

void random_rpentomino(Grid *grid, int count);
void specific_rpentomino(Grid *grid, int x, int y);

void random_diehard(Grid *grid, int count);
void specific_diehard(Grid *grid, int x, int y);

void random_acorn(Grid *grid, int count);
void specific_acorn(Grid *grid, int x, int y);

void random_bheptomino(Grid *grid, int count);
void specific_bheptomino(Grid *grid, int x, int y);

void random_herschel(Grid *grid, int count);
void specific_herschel(Grid *grid, int x, int y);

#endif // METHUSELAHS_H
