import cli
import m1/data_types

pub fn parse_command_test() {
  assert cli.parse_command(["add", "buy", "milk"]) == Ok(cli.Add("buy milk"))
  assert cli.parse_command(["list"]) == Ok(cli.ListTodos)
  assert cli.parse_command(["done", "3"]) == Ok(cli.Done(3))
  assert cli.parse_command(["done", "abc"])
    == Error(data_types.InvalidId("abc"))
  assert cli.parse_command(["nope"]) == Error(data_types.UnknownCommand("nope"))
  assert cli.parse_command([]) == Error(data_types.UnknownCommand(""))
}

fn sample_todos() -> List(data_types.Todo) {
  [
    data_types.Todo(1, "write tests", data_types.Pending),
    data_types.Todo(3, "read the tour", data_types.Done),
    data_types.Todo(7, "buy milk", data_types.Pending),
  ]
}

pub fn execute_add_test() {
  assert cli.execute(cli.Add("buy milk"), [])
    == Ok(cli.Outcome(
      [data_types.Todo(1, "buy milk", data_types.Pending)],
      "Added: buy milk",
    ))

  assert cli.execute(cli.Add("b"), [data_types.Todo(1, "a", data_types.Pending)])
    == Ok(cli.Outcome(
      [
        data_types.Todo(2, "b", data_types.Pending),
        data_types.Todo(1, "a", data_types.Pending),
      ],
      "Added: b",
    ))
}

pub fn execute_add_empty_test() {
  assert cli.execute(cli.Add(""), []) == Error(data_types.EmptyText)
  assert cli.execute(cli.Add("   "), []) == Error(data_types.EmptyText)
}

pub fn execute_list_test() {
  let todos = sample_todos()

  assert cli.execute(cli.ListTodos, todos)
    == Ok(cli.Outcome(
      todos,
      "#1 [ ] write tests\n#3 [x] read the tour\n#7 [ ] buy milk",
    ))

  assert cli.execute(cli.ListTodos, []) == Ok(cli.Outcome([], ""))
}

pub fn execute_done_test() {
  let todos = sample_todos()

  assert cli.execute(cli.Done(7), todos)
    == Ok(cli.Outcome(
      [
        data_types.Todo(1, "write tests", data_types.Pending),
        data_types.Todo(3, "read the tour", data_types.Done),
        data_types.Todo(7, "buy milk", data_types.Done),
      ],
      "Done: #7",
    ))
}

pub fn execute_done_missing_test() {
  assert cli.execute(cli.Done(99), sample_todos())
    == Error(data_types.NotFound(99))
}
