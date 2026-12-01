# Advent of Code 2026 (OCaml)

## Running a Day

Paste your puzzle input into `dayXX/input.txt` (and optionally the puzzle example into `dayXX/sample.txt`), write your solution in `dayXX/main.ml`, and run it with any of:

### `./aoc` (supports `--part1` / `--part2` / `--sample` directly)
```bash
./aoc day1                      # run both parts on day01/input.txt
./aoc day1 --part1              # run only part 1
./aoc day1 --part2              # run only part 2
./aoc day1 --part1 --sample     # run part 1 on day01/sample.txt
./aoc day1 --file custom.txt    # run on a custom input file
./aoc build                     # type-check & build all days
```
(`day1`, `day01`, and `1` all work interchangeably.)

### `just`
```bash
just day1                       # run both parts on day01/input.txt
just day1 --part1               # run only part 1 (or: just day1 part1)
just day1 --part1 --sample      # run part 1 on day01/sample.txt
just day 1 --part2 --sample     # parameterized form
just build                      # build all days
```

### `dune` directly
```bash
dune exec day01 -- --part1 --sample
dune build
```

## Project Layout

```text
.
├── aoc                 # CLI wrapper script
├── justfile            # `just` command shortcuts
├── dune-project        # Dune project definition
├── lib/
│   ├── aoc.mli         # Public interface for shared helpers
│   └── aoc.ml          # Input loading, parsing helpers, CLI runner & timing
└── day01/ .. day12/
    ├── dune            # Executable config for that day
    ├── main.ml         # Your part1 / part2 functions + input loader
    ├── input.txt       # Real puzzle input
    └── sample.txt      # Example input for quick testing
```

## Shared Helpers (`Aoc` module)

Available in every `dayXX/main.ml` without needing any `open`:

- `Aoc.load_input ~day:"day01"` — reads `input.txt` (or `sample.txt` with `--sample`, or `--file <path>`) into a `string`
- `Aoc.lines input` — splits into `string list` (handles `\r\n`, preserves leading spaces, drops a single trailing newline)
- `Aoc.paragraphs input` — splits on blank lines (`\n\n`) into `string list`
- `Aoc.int_lines input` — parses each non-empty line into `int list`
- `Aoc.read_file path` — reads any file path into a `string`
- `Aoc.run ~part1 ~part2 input` — dispatches `--part1` / `--part2` / both and prints answers with runtime

## Quick OCaml Cheatsheet (Coming from JS/Node)

- **Pipe operator**: `x |> f |> g` is `g (f x)`
- **Return an int from `part1`/`part2`**: `Int.to_string answer`
- **Debug print**: `Printf.printf "val = %d\n%!" x` (the `%!` flushes stdout immediately)
- **Lists**: `List.map`, `List.filter`, `List.filter_map`, `List.fold_left`, `List.sort Int.compare`
- **Recursion**: `let rec loop acc = function | [] -> acc | x :: xs -> loop (acc + x) xs`
- **Mutable hash table**: `let tbl = Hashtbl.create 64 in Hashtbl.replace tbl key value; Hashtbl.find_opt tbl key`
- **Interactive REPL**: run `ocaml` in your terminal to test one-liners
