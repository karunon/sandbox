import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/string

pub type Status {
  Pending
  Done
}

pub type Todo {
  Todo(id: Int, text: String, status: Status)
}

pub type TodoError {
  EmptyText
  NotFound(Int)
  InvalidId(String)
  UnknownCommand(String)
}

pub fn format_status(status: Status) -> String {
  case status {
    Pending -> "pending"
    Done -> "done"
  }
}

pub fn format_todo(item: Todo) -> String {
  let mark = case item.status {
    Pending -> " "
    Done -> "x"
  }

  "#" <> int.to_string(item.id) <> " [" <> mark <> "] " <> item.text
}

pub fn format_todos(todos: List(Todo)) -> String {
  todos
  |> list.map(format_todo)
  |> string.join("\n")
}

pub fn add_todo(
  todos: List(Todo),
  text: String,
) -> Result(List(Todo), TodoError) {
  case string.trim(text) {
    "" -> Error(EmptyText)
    trimmed -> Ok([Todo(list.length(todos) + 1, trimmed, Pending), ..todos])
  }
}

pub fn find_todo(todos: List(Todo), id: Int) -> Option(Todo) {
  case todos {
    [] -> None
    [item, ..rest] ->
      case item.id == id {
        True -> Some(item)
        False -> find_todo(rest, id)
      }
  }
}

pub fn mark_done(todos: List(Todo), id: Int) -> Result(List(Todo), TodoError) {
  case todos {
    [] -> Error(NotFound(id))
    [item, ..rest] -> {
      case item.id == id {
        True -> Ok([Todo(..item, status: Done), ..rest])
        False -> {
          case mark_done(rest, id) {
            Ok(updated) -> Ok([item, ..updated])
            Error(error) -> Error(error)
          }
        }
      }
    }
  }
}

pub fn count_done(todos: List(Todo)) -> Int {
  list.fold(todos, 0, fn(count, item) {
    case item.status {
      Done -> count + 1
      Pending -> count
    }
  })
}

pub fn parse_id(input: String) -> Result(Int, TodoError) {
  case int.parse(input) {
    Ok(id) -> Ok(id)
    Error(_) -> Error(InvalidId(input))
  }
}
