# Advent of Code 2026 (Raku)

Solutions to [Advent of Code 2026](https://adventofcode.com/2026) in Raku,
developed in a devcontainer.

## Getting started

1. Open the repo in VS Code and choose **Reopen in Container**. The
   container uses the official `rakudo-star` image and installs
   dependencies automatically (`make install` re-runs this).
2. Run `make help` to see the available commands.

## How it works

Every puzzle takes multiple lines of text as input, so each day's solution
is a module exposing two functions that receive the input as an array of
lines:

```raku
our sub part1(@lines) { ... }
our sub part2(@lines) { ... }
```

The runner (`bin/aoc.raku`) loads `AOC::Day::DNN`, reads
`inputs/NN.txt` into lines, and prints both answers.

## Layout

| Path | Purpose |
|------|---------|
| `lib/AOC/Day/DNN.rakumod` | One solution module per day |
| `lib/AOC/Input.rakumod` | Shared parsers: `read-lines`, `read-grid`, `read-ints`, `read-paragraphs`, plus string variants for tests |
| `lib/AOC/Grid.rakumod` | Grid helpers: bounds checks, 4/8-way neighbours, `find-all` |
| `t/dayNN.rakutest` | Tests per day, using the puzzle's example input |
| `inputs/` | Real puzzle inputs (**gitignored**, AoC asks that they aren't shared) |
| `templates/` | Scaffolding used by `make new` |
| `bin/aoc.raku` | Runner |

## Daily workflow

```bash
make new DAY=5         # create module, test and empty input for day 5
# paste example into t/day05.rakutest, real input into inputs/05.txt
make test-day DAY=5    # develop against the example
make run DAY=5         # answers for the real input
```

Anything reusable that turns up while solving (a parser, a grid walk, a
priority queue) gets promoted into `lib/AOC/`.

## Testing

Tests use Raku's built-in `Test` module and are run with `prove6`
(`make test` for all, `make test-day DAY=N` for one). `Test::Output` is
installed for capturing printed output if needed.