// M1 Basics: values, functions, type annotations, string concat, int ops
//
// ポイント:
// - 関数の戻り値は「最後の式」。return は書かない。
// - String の連結は `<>`。
// - Int の剰余は `%`、Int の除算は `/`（整数除算）。

pub fn greeting(name: String) -> String {
  "Hello, " <> name <> "!"
}

pub fn add(a: Int, b: Int) -> Int {
  a + b
}

pub fn is_even(n: Int) -> Bool {
  n % 2 == 0
}
