import m1/data_types
import storage

pub fn encode_todos_empty_test() {
  assert storage.encode_todos([]) == ""
}

pub fn encode_todos_test() {
  assert storage.encode_todos([
      data_types.Todo(1, "write tests", data_types.Pending),
      data_types.Todo(3, "read the tour", data_types.Done),
      data_types.Todo(7, "buy milk", data_types.Pending),
    ])
    == "1|pending|write tests\n3|done|read the tour\n7|pending|buy milk"
}
