// M1 Basics: values, functions, type annotations, string concat, int ops
//
// ポイント:
// - 関数の戻り値は「最後の式」。return は書かない。
// - String の連結は `<>`。
// - Int の剰余は `%`、Int の除算は `/`（整数除算）。

import gleam/int

pub fn celsius_to_fahrenheit(celsius: Float) -> Float {
  celsius *. 9.0 /. 5.0 +. 32.0
}

pub fn average(a: Int, b: Int) -> Float {
  int.to_float(a + b) /. 2.0
}

pub fn greeting(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn add(a: Int, b: Int) -> Int {
  a + b
}

pub fn is_even(n: Int) -> Bool {
  n % 2 == 0
}
