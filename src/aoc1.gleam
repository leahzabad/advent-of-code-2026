import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/string
import simplifile

pub fn main() {
  io.println("Hello, World!")

  let temp = case simplifile.read("src/input1.txt") {
    Ok(contents) ->
      contents
      |> string.split("\n")
      |> list.filter_map(fn(line) {
        case int.parse(string.trim(line)) {
          Ok(number) -> Ok(number)
          Error(_) -> Error(Nil)
        }
      })

    Error(_) -> {
      io.println("Could not read src/input1.txt")
      []
    }
  }
  //idk how any of this above stuff works cuz ive never used simplifile
  //basically the above stuff just makes the input a list to use below

  let counting = fn(x) {
    //this is how the freq is counted
    case x {
      option.Some(i) -> i + 1
      option.None -> 1
    }
  }

  let res =
    list.fold(temp, dict.new(), fn(count, item) {
      dict.upsert(count, item, counting)
    })
  //res is now a dict of (id, frequency)

  //echo list.map(dict.keys(res), int.to_string)
  //echo list.map(dict.values(res), int.to_string)

  let dee = dict.to_list(res)
  let doo = list.sort(dee, by: fn(x, y) { int.compare(x.1, y.1) })
  //this is for part 1, legit for part 2 you just swap x and y

  let top =
    list.take(doo, 3)
    |> list.map(fn(n) { n.0 })
  //grabs the top 3 vals and makes it
  //a list of just the keys/items

  let final = int.product(top)
  //multiples the list / top 3 together!
  echo final
}
