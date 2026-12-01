# Advent of Code 2026 runner (wraps ./aoc / dune exec)
# Examples:
#   just day1
#   just day1 --part1
#   just day1 --part1 --sample
#   just day 1 --part2 --sample

default:
    @just --list

# Build all days
build:
    dune build

# Run any day by number: just day 1 --part1 --sample
day n *args:
    @./aoc "{{n}}" {{args}}

day1 *args:
    @./aoc day01 {{args}}

day2 *args:
    @./aoc day02 {{args}}

day3 *args:
    @./aoc day03 {{args}}

day4 *args:
    @./aoc day04 {{args}}

day5 *args:
    @./aoc day05 {{args}}

day6 *args:
    @./aoc day06 {{args}}

day7 *args:
    @./aoc day07 {{args}}

day8 *args:
    @./aoc day08 {{args}}

day9 *args:
    @./aoc day09 {{args}}

day10 *args:
    @./aoc day10 {{args}}

day11 *args:
    @./aoc day11 {{args}}

day12 *args:
    @./aoc day12 {{args}}
