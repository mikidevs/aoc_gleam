import day_01
import shared

pub fn part1_test() {
  let expected = shared.read_file("input/day_01.txt")
  let part1 = day_01.part1(expected)

  assert part1 == expected
}
