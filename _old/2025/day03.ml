let input = {|987654321111111
811111111111119
234234234234278
818181911112111
|}

let find_index_and_value pred arr =
  let len = Array.length arr in
  let rec aux i =
    if i >= len then None
    else
      let x = arr.(i) in
      if pred x then Some (i, x)
      else aux (i + 1)
  in
  aux 0

(* let part1 = 
  let strs = String.split_on_char '\n' (String.trim input)
  |> List.map (fun s -> List.init (String.length s) (fun i -> (String.get s i) |> String.make 1 |> int_of_string)) in

  let str_arr = List.map (Array.of_list) strs in
  let rec loop acc i arr = 
    if List.length acc == 2 || i < 0 then acc
    else 
        let idx_value = find_index_and_value ((==) i) arr in
        match acc, idx_value with
        | [], Some (idx, v) -> loop ((idx, v)::acc) i (arr.(idx) <- 0; arr) 
        | (idx1, _)::r, Some (idx2, n2) -> 
            if idx1 > idx2
              then loop ((idx2, n2)::r) i (arr.(idx2) <- 0; arr)
              else loop (r @ [(idx2, n2)]) i (arr.(idx2) <- 0; arr)
        | _, None -> loop acc (pred i) arr 
  in
  List.map (loop [] 9) str_arr *)