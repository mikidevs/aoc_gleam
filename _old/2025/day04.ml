let input = {|..@@.@@@@.
@@@.@.@.@@
@@@@@.@.@@
@.@@@@..@.
@@.@@@@.@@
.@@@@@@@.@
.@.@.@.@@@
@.@@@.@@@@
.@@@@@@@@.
@.@.@@@.@.
|}

let get arr (x, y) = arr.(y).(x)

let dirs = [
  (-1, -1); (0, -1); (1, -1);
  (-1, 0);           (1, 0);
  (-1, 1); (0, 1); (1, 1);
]

let get_dirs x y bound_x bound_y =
  let rec loop dirs acc:(int * int) list =
    match dirs with
    | [] -> acc
    | (x1, y1)::r -> 
        let addx = x + x1 in
        let addy = y + y1 in
        let coord = (addx, addy) in
        if addx >= 0 && addy >= 0 && addx <= bound_x && addy <= bound_y
          then loop r (coord::acc) else loop r acc
  in 
  loop dirs []

let part1 input = 
  let grid = 
    Array.of_list (String.split_on_char '\n' (String.trim input))
    |> Array.map (fun s -> Array.init (String.length s) (String.get s))
  in
  let bound_y = (Array.length grid) - 1 in
  let bound_x = (Array.length grid.(0)) - 1 in
  Array.mapi (fun y ys ->
    Array.mapi (fun x c -> 
      if c == '@' then 
      begin
        let dirs = get_dirs x y in 
        let l = List.map (get grid) (dirs bound_x bound_y)
        |> List.filter ((==) '@') in
        if (List.length l < 4) then 1 else 0
      end
      else 0
    ) ys
  ) grid
  |> Array.map (Array.fold_left (+) 0)
  |> Array.fold_left (+) 0
  |> string_of_int

let exists_matrix f a =
  let n = Array.length a in
  let rec loop i =
    if i = n then false
    else if Array.exists f a.(i) then true
    else loop (succ i) in
  loop 0

let count = ref 0

let find_mask grid =
  let bound_y = (Array.length grid) - 1 in
  let bound_x = (Array.length grid.(0)) - 1 in
  Array.mapi (fun y ys ->
    Array.mapi (fun x c -> 
      if c == '@' then 
        let dirs = get_dirs x y in 
        let l = List.map (get grid) (dirs bound_x bound_y)
        |> List.filter ((==) '@') in
        if (List.length l < 4) then begin count := succ !count; 1 end
        else 0
      else 0
    ) ys
  ) grid

let apply_mask mask grid =
  Array.map2 (fun c_arr i_arr -> 
    Array.map2 (fun c i -> if i == 1 then '.' else c) c_arr i_arr
  ) grid mask 

let part2 input =
  let grid = 
    Array.of_list (String.split_on_char '\n' (String.trim input))
    |> Array.map (fun s -> Array.init (String.length s) (String.get s))
  in
  let rec loop grid = 
    let mask = find_mask grid in
    if not (exists_matrix ((==) 1) mask ) then grid
    else loop (apply_mask mask grid)
  in 
  let _ = (!count, loop grid) 
  in !count |> string_of_int