(** Shared helpers and CLI runner for Advent of Code 2026. *)

val load_input : day:string -> string
(** [load_input ~day] reads the puzzle input for [day] (e.g. ["day01"]) into a
    string. Uses [input.txt] by default, [sample.txt] when [--sample] / [-s] is
    passed, or the path given to [--file <path>]. *)

val read_file : string -> string
(** [read_file path] reads the entire contents of [path] into a string. *)

val lines : string -> string list
(** [lines input] splits [input] into lines, normalizing CRLF to LF and dropping
    a single trailing newline at EOF while preserving leading whitespace. *)

val paragraphs : string -> string list
(** [paragraphs input] splits [input] on blank lines (["\n\n"]). *)

val int_lines : string -> int list
(** [int_lines input] parses each non-empty line of [input] as an integer. *)

val run :
  part1:(string -> string) -> part2:(string -> string) -> string -> unit
(** [run ~part1 ~part2 input] runs part 1, part 2, or both based on CLI flags
    ([--part1] / [--part2]) and prints each answer with its runtime. *)

val viz_enabled : unit -> bool
(** [viz_enabled ()] returns [true] unless [--no-viz] was passed on the CLI. *)
