let part1 (input : string) : string =
  let nums = Aoc.int_lines input in
  let counts = Hashtbl.create 64 in

  List.iter (fun num ->
    let prev = Hashtbl.find_opt counts num |> Option.value ~default:0 in
    Hashtbl.replace counts num (prev + 1)
  ) nums;

  let sorted =
    counts
    |> Hashtbl.to_seq
    |> List.of_seq
    |> List.sort (fun (_n1, c1) (_n2, c2) -> Int.compare c2 c1)
  in

  match sorted with
  | (n1, c1) :: (n2, c2) :: (n3, c3) :: _ ->
      Printf.printf "1st: %d (count: %d)\n%!" n1 c1;
      Printf.printf "2nd: %d (count: %d)\n%!" n2 c2;
      Printf.printf "3rd: %d (count: %d)\n%!" n3 c3;
      Int.to_string (n1 * n2 * n3)
  | _ ->
    "fewer than 3 unique numbers"

let part2 (input : string) : string =
  let nums = Aoc.int_lines input in
  let counts = Hashtbl.create 64 in

  List.iter (fun num ->
    let prev = Hashtbl.find_opt counts num |> Option.value ~default:0 in
    Hashtbl.replace counts num (prev + 1)
  ) nums;

  let sorted =
    counts
    |> Hashtbl.to_seq
    |> List.of_seq
    |> List.sort (fun (_n1, c1) (_n2, c2) -> Int.compare c1 c2)
  in

  match sorted with
  | (n1, c1) :: (n2, c2) :: (n3, c3) :: _ ->
      Printf.printf "1st: %d (count: %d)\n%!" n1 c1;
      Printf.printf "2nd: %d (count: %d)\n%!" n2 c2;
      Printf.printf "3rd: %d (count: %d)\n%!" n3 c3;
      Int.to_string (n1 * n2 * n3)
  | _ ->
    "fewer than 3 unique numbers"

let () =
  let input = Aoc.load_input ~day:"day01" in
  Aoc.run ~part1 ~part2 input
