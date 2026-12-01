import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/string
import simplifile

pub fn main() {
  io.println("Hello, World!")
  let assert Ok(content) = simplifile.read("src/input1.txt")
  part1(temp)
  
  
}

pub fn readfile(file){
  file
  |> string.split("\n")
  |> list.map(int.parse)
}

pub fn frequency(temp){
  list.fold(temp, dict.new(), fn(count, item) {
      dict.upsert(count, item, fn(counting)) {
        option.Some(i) -> i + 1
        option.None -> 1
      }
    })
}

pub fn part1(input){
  let res = readfile(input)
  |> frequency()
  |> dict.to_list()
  |> list.sort(by: fn(x, y) { int.compare(x.1, y.1) })
  |> list.take(3)
  |> list.map(fn(n) { n.0 })
  |> int.product()
  |> echo
}
