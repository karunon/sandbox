import m1/data_types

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
