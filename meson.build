project('conway', 'c',
  version: '1.0.0',
  default_options: [
    'warning_level=3', # default is 1 (-Wall), 2 (-Wall -Wextra), 3 (-Wall -Wextra -Wpedantic)
    'buildtype=release',
    'c_std=gnu17'
  ]
)

curses_dep = dependency('curses')

executable('conway',
  'src/main_ncurses.c', 'src/life.c', 'src/pattern/methuselahs.c',
  'src/pattern/oscillator.c', 'src/pattern/spaceship.c', 'src/pattern/still.c',
  dependencies: curses_dep,
  install: true)
