import gleam/option.{None, Some}
import m1/data_types

fn sample_todos() -> List(data_types.Todo) {
  [
    data_types.Todo(1, "write tests", data_types.Pending),
    data_types.Todo(3, "read the tour", data_types.Done),
    data_types.Todo(7, "buy milk", data_types.Pending),
  ]
}

pub fn format_status_test() {
  assert data_types.format_status(data_types.Pending) == "pending"
  assert data_types.format_status(data_types.Done) == "done"
}

pub fn format_todo_test() {
  assert data_types.format_todo(data_types.Todo(
      1,
      "write tests",
      data_types.Done,
    ))
    == "#1 [x] write tests"
  assert data_types.format_todo(data_types.Todo(
      2,
      "buy milk",
      data_types.Pending,
    ))
    == "#2 [ ] buy milk"
}

pub fn format_todos_test() {
  assert data_types.format_todos([]) == ""
  assert data_types.format_todos(sample_todos())
    == "#1 [ ] write tests\n#3 [x] read the tour\n#7 [ ] buy milk"
}

pub fn add_todo_test() {
  assert data_types.add_todo([], "") == Error(data_types.EmptyText)
  assert data_types.add_todo([], " ") == Error(data_types.EmptyText)
  assert data_types.add_todo([], "  buy milk  ")
    == Ok([data_types.Todo(1, "buy milk", data_types.Pending)])
}

pub fn find_todo_test() {
  assert data_types.find_todo(sample_todos(), 1)
    == Some(data_types.Todo(1, "write tests", data_types.Pending))
  assert data_types.find_todo(sample_todos(), 2) == None
  assert data_types.find_todo([], 1) == None
}

pub fn mark_done_test() {
  assert data_types.mark_done(sample_todos(), 7)
    == Ok([
      data_types.Todo(1, "write tests", data_types.Pending),
      data_types.Todo(3, "read the tour", data_types.Done),
      data_types.Todo(7, "buy milk", data_types.Done),
    ])
  assert data_types.mark_done(sample_todos(), 99)
    == Error(data_types.NotFound(99))
}

pub fn count_done_test() {
  assert data_types.count_done(sample_todos()) == 1
  assert data_types.count_done([]) == 0
  assert data_types.count_done([
      data_types.Todo(1, "write tests", data_types.Done),
      data_types.Todo(3, "read the tour", data_types.Done),
      data_types.Todo(7, "buy milk", data_types.Done),
    ])
    == 3
}

pub fn parse_id_test() {
  assert data_types.parse_id("42") == Ok(42)
  assert data_types.parse_id("abc") == Error(data_types.InvalidId("abc"))
  assert data_types.parse_id("") == Error(data_types.InvalidId(""))
}
