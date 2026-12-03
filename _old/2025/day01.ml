let head_tail = function 
  | "" -> None
  | s -> Some (s.[0], String.sub s 1 (String.length s - 1))

let map_fst f (x, y) = (f x, y)

let map_snd f (x, y) = (x, f y)

let mod_pos a m =
  let r = a mod m in
  if r < 0 then r + m else r


let char_to_op = function
  | 'L' -> (-)
  | 'R' -> (+)
  | _ -> (fun _ _ -> 0)

let rec count_zeroes_1 (acc: int * int) (turns: ((int -> int -> int) * int) list) =
  match acc, turns with
  | _, [] -> acc
  | (c, n), (op, am)::r ->
    let sum = op c am in
    let m = mod_pos sum 100 in
    count_zeroes_1 (m, n + if m == 0 then 1 else 0) r
 
 (* let rec count_zeroes_2 (acc: int * int) (turns: (char * int) list) =
  match acc, turns with
  | _, [] -> acc
  | (c, n), (op, am)::r -> match op with
    | 'R' -> 
      let sum = c + am in
      let w = sum / 100 in 
      let m = sum mod 100 in
      count_zeroes_2 (m, n + w) r
    | 'L' ->
      let sum = c - am in
      let m = ((sum mod 100) + 100) mod 100 in
      let w = if sum > 0 then 0 else 1 + ((am - c) / 100) in
      count_zeroes_2 (m, n + w) r
    | _ -> acc *)

let input = {|
L50
L50
R50
R50
R100
L100
|}

let day01 = 
  (* let input = Input.read_file "inputs/day_01input.txt" in *)
  input
    |> (String.split_on_char '\n') 
    |> List.filter_map head_tail
    |> List.map (map_fst char_to_op)
    |> List.map (map_snd int_of_string)
    (* |> count_zeroes_2 (50, 0) *)
    |> count_zeroes_1 (50, 0)
    |> snd
    |> string_of_int
    |> print_endline
