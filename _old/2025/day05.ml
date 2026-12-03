let input = {|3-5
10-14
16-20
12-18

1
5
8
11
17
32
|}

let to_ends x = 
  match (String.split_on_char '-' x) with
  | [s; e] -> (int_of_string s, int_of_string e)
  | _ -> (0, 0)

let is_between n (s, e) =
  if n <= e && n >= s then true else false

let part1 input =
  let (ranges, nums) = String.split_on_char '\n' (String.trim input)
  |> List.partition (fun s -> String.contains s '-') in
  let nums = (List.drop 1 nums) |> List.map int_of_string in
  let ranges = List.map to_ends ranges in
  List.map (fun i -> 
    let fresh =
      (List.map (is_between i) ranges)
      |> List.fold_left (||) false
    in if fresh then 1 else 0
  ) 
  nums
  |> List.fold_left (+) 0

(* module IntSet = Set.Make(Int) *)

let min_list = function
  | [] -> invalid_arg "min_list: empty list"
  | x :: xs ->
      List.fold_left min x xs

let max_list = function
  | [] -> invalid_arg "max_list: empty list"
  | x :: xs ->
      List.fold_left max x xs

let part2 input =
  let (ranges, _) = String.split_on_char '\n' (String.trim input)
  |> List.partition (fun s -> String.contains s '-') in
  let ranges = List.map to_ends ranges in
  let (starts, ends) = List.split ranges in
  (min_list starts, max_list ends)
  