import gleam/int
import gleam/result
import gleam/string
import m1/data_types

pub type Command {
  Add(String)
  ListTodos
  Done(Int)
}

pub type Outcome {
  Outcome(todos: List(data_types.Todo), message: String)
}

pub fn parse_command(
  args: List(String),
) -> Result(Command, data_types.TodoError) {
  case args {
    ["add", ..words] -> Ok(Add(string.join(words, " ")))
    ["list"] -> Ok(ListTodos)
    ["done", id] -> {
      data_types.parse_id(id)
      |> result.map(Done)
    }
    [unknown, ..] -> Error(data_types.UnknownCommand(unknown))
    [] -> Error(data_types.UnknownCommand(""))
  }
}

pub fn execute(
  command: Command,
  todos: List(data_types.Todo),
) -> Result(Outcome, data_types.TodoError) {
  case command {
    Add(text) -> {
      case data_types.add_todo(todos, text) {
        Ok(updated) -> Ok(Outcome(updated, "Added: " <> text))
        Error(error) -> Error(error)
      }
    }
    ListTodos -> Ok(Outcome(todos, data_types.format_todos(todos)))
    Done(id) -> {
      case data_types.mark_done(todos, id) {
        Ok(updated) -> Ok(Outcome(updated, "Done: #" <> int.to_string(id)))
        Error(error) -> Error(error)
      }
    }
  }
}
