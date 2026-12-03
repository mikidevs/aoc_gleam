import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string

pub fn part1(input: String) {
  // let input = "2333133121414131402"
  let input = "12345"

  let flatlist =
    input
    |> string.split("")
    |> list.index_map(fn(e, i) {
      let assert Ok(int) = int.parse(e)
      case i % 2 == 0 {
        True -> string.repeat(i / 2 |> int.to_string, int) |> string.split("")
        False -> {
          string.repeat(".", int) |> string.split("")
        }
      }
    })
    |> list.flatten

  let dict_list =
    flatlist
    |> list.index_fold(dict.new(), fn(acc, e, i) { dict.insert(acc, i, e) })

  frag_map(dict_list, dict.size(dict_list) - 1, [])
}

fn frag_map(d: dict.Dict(Int, String), len: Int, acc: List(String)) {
  let assert Ok(first) = dict.get(d, 0)
  case first {
    "." -> frag_map(dict.delete(d, len), len - 1, [first, ..acc])
    _ -> frag_map(d, len, [first, ..acc])
  }
  // case l1 {
  //   [x, ..xs], [y, ..ys] ->
  //     case x {
  //       "." -> frag_map(xs, ys, [y, ..acc])
  //       _ -> frag_map(xs, [y, ..ys], [x, ..acc])
  //     }
  //   _, _ -> acc
  // }
}
