let to_ends x = 
  match (String.split_on_char '-' x) with
  | [s; e] -> (int_of_string s, int_of_string e)
  | _ -> (0, 0)

let range = function
  | (a , b) ->
    let len = b - a + 1 in
    if len <= 0 then [] else
      List.init len ((+) a)

let is_repeated i = 
  let s = string_of_int i in
  let len = String.length s in
  if len mod 2 != 0
  then false
  else String.equal (String.sub s 0 (len / 2)) (String.sub s (len / 2) (len / 2))

let split_into s n =
  let len = String.length s / n in
  List.init n (fun i -> String.sub s (i * len) len)

let factors n =
  let lim = n / 2 in
  let rec loop acc n i =
    if i > lim then n::acc 
    else if 
      n mod i == 0 then loop (i::acc) n (succ i) else loop acc n (succ i)
  in
  loop [] n 2

let is_repeated_2 i =
  let s = string_of_int i in
  let len = String.length s in
  let fact = factors len in
  let splits = List.map (split_into s) fact in 
  List.map (fun l -> 
    match l with
    | _::[] -> false
    | f::_ -> List.for_all (String.equal f) l
    | _ -> false
  ) splits
  |> List.fold_left (||) false

let part1 input = 
  let input = String.trim input in
  input
  |> String.split_on_char ','
  |> List.map (fun f -> 
    f 
    |> to_ends 
    |> range 
    |> List.filter is_repeated 
  )
  |> List.concat
  |> List.fold_left (+) 0

let part2 input = 
  let input = String.trim input in
  input
  |> String.split_on_char ','
  |> List.map (fun f -> 
    f 
    |> to_ends 
    |> range 
    |> List.filter is_repeated_2
  )
  |> List.concat
  |> List.fold_left (+) 0