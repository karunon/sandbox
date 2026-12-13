import gleam/int
import gleam/list
import gleam/string
import m1/data_types

pub fn encode_todos(todos: List(data_types.Todo)) -> String {
  todos
  |> list.map(fn(item) {
    int.to_string(item.id)
    <> "|"
    <> data_types.format_status(item.status)
    <> "|"
    <> item.text
  })
  |> string.join("\n")
}
