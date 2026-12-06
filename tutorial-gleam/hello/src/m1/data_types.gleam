import gleam/int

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
