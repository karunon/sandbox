import argv
import cli
import gleam/io
import gleam/string

pub fn main() -> Nil {
  let result = argv.load().arguments |> cli.parse_command
  case result {
    Ok(command) -> {
      case cli.execute(command, []) {
        Ok(outcome) -> io.println(outcome.message)
        Error(e) -> io.println(string.inspect(e))
      }
    }
    Error(e) -> io.println(string.inspect(e))
  }
}
