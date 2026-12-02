import gleam/int
import gleam/list
import gleam/string
import simplifile

pub fn position(letter) {
  case letter {
    "r" -> 1
    "o" -> 2
    "y" -> 3
    "g" -> 4
    "b" -> 5
    "v" -> 6
    _ -> 0
  }
}

pub fn compare(l, p) {
  case l == p {
    True -> 6
    False -> {
      let path = ["r", "o", "y", "g", "b", "v"]
      let pos = position(p)
      let comp = list.split(path, pos)
      case list.contains(comp.1, l) {
        True -> {
          int.absolute_value(int.subtract(position(p), position(l)))
        }
        False -> 6 - int.absolute_value(int.subtract(position(p), position(l)))
      }
    }
  }
}

pub fn rearrange(program) {
  //this function is just part 2
  // roygbv
  // rvbgyo sorting order
  let res =
    list.map(["r", "v", "b", "g", "y", "o"], fn(x) {
      string.repeat(x, times: list.count(program, fn(a) { a == x }))
    })
    |> string.concat()
  res
}

// old brute force solution
//   let r = string.repeat("r", times: list.count(program, fn(a) { a == "r" }))
//   let o = string.repeat("o", times: list.count(program, fn(a) { a == "o" }))
//   let y = string.repeat("y", times: list.count(program, fn(a) { a == "y" }))
//   let b = string.repeat("b", times: list.count(program, fn(a) { a == "b" }))
//   let g = string.repeat("g", times: list.count(program, fn(a) { a == "g" }))
//   let v = string.repeat("v", times: list.count(program, fn(a) { a == "v" }))
//   let res = string.concat([r, v, b, g, y, o])

pub fn main() {
  let assert Ok(input) = simplifile.read(from: "src/input2.txt")

  input
  |> string.trim()
  |> string.to_graphemes()
  |> rearrange()
  //remove these two for part 1
  |> string.to_graphemes()
  // ^^^
  |> list.fold(#(0, "r"), fn(inc, letter) {
    let #(count, prev) = inc
    #(count + compare(letter, prev), letter)
  })
  |> echo
}
