import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/string
import simplifile

pub fn main() {
  io.println("Hello, World!")
  let assert Ok(content) = simplifile.read("day1/src/input1.txt")
  part1(content)
}

pub fn readfile(file) {
  file
  |> string.split("\n")
  |> list.map(int.parse)
  |> result.values()
}

pub fn frequency(temp) {
  list.fold(temp, dict.new(), fn(count, item) {
    dict.upsert(count, item, fn(counting) {
      case counting {
        option.Some(i) -> i + 1
        option.None -> 1
      }
    })
  })
}

pub fn part1(input) {
  let res =
    readfile(input)
    |> frequency()
    |> dict.to_list()
    |> list.sort(by: fn(x, y) { int.compare(y.1, x.1) })
    |> list.take(3)
    |> list.map(fn(n) { n.0 })
    |> int.product()
    |> echo
}
