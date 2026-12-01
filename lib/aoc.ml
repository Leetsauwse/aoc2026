type part_selection =
  | Part1
  | Part2
  | Both

type cli_config = {
  part : part_selection;
  use_sample : bool;
  file_override : string option;
  no_viz : bool;
}

let last_loaded_path : string option ref = ref None

let usage () =
  print_endline
    "Usage: <day> [OPTIONS]\n\n\
     Options:\n\
    \  --part1, -1, part1    Run only part 1\n\
    \  --part2, -2, part2    Run only part 2\n\
    \  --sample, -s, sample  Read sample.txt instead of input.txt\n\
    \  --file <path>, -f     Read input from a custom file path\n\
    \  --no-viz              Disable terminal visualizations\n\
    \  --help, -h            Show this help message"

let parse_args () : cli_config =
  let args = Array.to_list Sys.argv |> List.tl in
  let rec loop cfg = function
    | [] -> cfg
    | ("--help" | "-h") :: _ ->
        usage ();
        exit 0
    | "--" :: rest -> loop cfg rest
    | ("--part1" | "-1" | "part1" | "1") :: rest ->
        loop { cfg with part = Part1 } rest
    | ("--part2" | "-2" | "part2" | "2") :: rest ->
        loop { cfg with part = Part2 } rest
    | ("--sample" | "--example" | "-s" | "sample" | "example") :: rest ->
        loop { cfg with use_sample = true } rest
    | ("--no-viz" | "no-viz") :: rest ->
        loop { cfg with no_viz = true } rest
    | ("--file" | "-f") :: path :: rest ->
        loop { cfg with file_override = Some path } rest
    | ("--file" | "-f") :: [] ->
        prerr_endline "Error: --file requires a path argument.";
        exit 1
    | arg :: _ ->
        Printf.eprintf "Unknown argument: %s\n\n" arg;
        usage ();
        exit 1
  in
  loop
    { part = Both; use_sample = false; file_override = None; no_viz = false }
    args

let viz_enabled () : bool = not (parse_args ()).no_viz

let read_file (path : string) : string =
  In_channel.with_open_text path In_channel.input_all

let resolve_input_path ~day (cfg : cli_config) : string =
  match cfg.file_override with
  | Some custom ->
      if Sys.file_exists custom then custom
      else
        let in_day = Filename.concat day custom in
        if Sys.file_exists in_day then in_day
        else (
          Printf.eprintf "Error: input file not found: %s (also checked %s)\n"
            custom in_day;
          exit 1)
  | None ->
      let filename = if cfg.use_sample then "sample.txt" else "input.txt" in
      let from_root = Filename.concat day filename in
      if Sys.file_exists from_root then from_root
      else if Sys.file_exists filename then filename
      else (
        Printf.eprintf "Error: could not find %s (or %s in current directory)\n"
          from_root filename;
        exit 1)

let load_input ~day : string =
  let cfg = parse_args () in
  let path = resolve_input_path ~day cfg in
  last_loaded_path := Some path;
  read_file path

let normalize_newlines (s : string) : string =
  let buf = Buffer.create (String.length s) in
  let len = String.length s in
  let rec loop i =
    if i >= len then Buffer.contents buf
    else if s.[i] = '\r' && i + 1 < len && s.[i + 1] = '\n' then (
      Buffer.add_char buf '\n';
      loop (i + 2))
    else (
      Buffer.add_char buf s.[i];
      loop (i + 1))
  in
  loop 0

let strip_single_trailing_newline (s : string) : string =
  let len = String.length s in
  if len > 0 && s.[len - 1] = '\n' then String.sub s 0 (len - 1) else s

let lines (input : string) : string list =
  let normalized = input |> normalize_newlines |> strip_single_trailing_newline in
  if normalized = "" then [] else String.split_on_char '\n' normalized

let paragraphs (input : string) : string list =
  let normalized = input |> normalize_newlines |> strip_single_trailing_newline in
  if normalized = "" then []
  else
    let all_lines = String.split_on_char '\n' normalized in
    let rec group current acc = function
      | [] ->
          let acc =
            if current = [] then acc
            else String.concat "\n" (List.rev current) :: acc
          in
          List.rev acc
      | "" :: rest ->
          let acc =
            if current = [] then acc
            else String.concat "\n" (List.rev current) :: acc
          in
          group [] acc rest
      | line :: rest -> group (line :: current) acc rest
    in
    group [] [] all_lines

let int_lines (input : string) : int list =
  lines input
  |> List.filter_map (fun line ->
         let trimmed = String.trim line in
         if trimmed = "" then None else Some (int_of_string trimmed))

let run_part label fn input =
  let t0 = Unix.gettimeofday () in
  let result = fn input in
  let elapsed_ms = (Unix.gettimeofday () -. t0) *. 1000.0 in
  Printf.printf "%s: %s (%.2f ms)\n%!" label result elapsed_ms

let run ~part1 ~part2 input =
  let cfg = parse_args () in
  (match !last_loaded_path with
  | Some path ->
      if String.length (String.trim input) = 0 then
        Printf.printf "[%s] (empty file)\n%!" path
      else Printf.printf "[%s]\n%!" path
  | None -> ());
  match cfg.part with
  | Part1 -> run_part "Part 1" part1 input
  | Part2 -> run_part "Part 2" part2 input
  | Both ->
      run_part "Part 1" part1 input;
      run_part "Part 2" part2 input
