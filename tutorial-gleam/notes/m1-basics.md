# M1: Basics メモ

参考: [Gleam Language Tour - Basics](https://tour.gleam.run/basics/)

## 関数

```gleam
pub fn add(a: Int, b: Int) -> Int {
  a + b
}
```

- 戻り値は**最後の式**。`return` は書かない。
- 引数・戻り値に型を書く（型注釈は必須）。
- `pub` を付けると他モジュールから使える。

## 値と `let`

```gleam
let name = "Gleam"   // 再代入はできない
```

- `let` は束縛であって、可変変数ではない（Rust の `let` に近い。`mut` はない）。

## 文字列

```gleam
"Hello, " <> name <> "!"   // 連結は <>
```

- Rust の `+` / `format!` とは違う。`<>` は文字列専用。

## 数値: Int と Float は別型

```gleam
1 + 2          // Int
1.0 +. 2.0     // Float（演算子にドットが付く）
10 / 3         // Int の整数除算
10 % 3         // Int の剰余
int.to_float(3) // Int -> Float は明示変換
```

- Float の四則演算は `+.` `-.` `*.` `/.`。
- Int と Float の暗黙変換はない。混ぜるとコンパイルエラー。
- 優先順位は `*.` `/.` が `+.` `-.` より高い（`a +. b /. 2.0` は `a +. (b /. 2.0)`）。

## テスト（gleeunit）

```gleam
pub fn greeting_test() {
  assert greeting("Gleam") == "Hello, Gleam!"
}
```

- テスト関数は `_test` で終わる名前にする。
- `assert 条件` で失敗時にテストが落ちる。
- `gleam test` で全モジュールの `_test` 関数が実行される。
- `gleam format` で整形できる。

## Rust との違いメモ

| 項目 | Gleam | Rust |
|---|---|---|
| 文字列連結 | `<>` | `+` / `format!` |
| Float 演算 | `+.` `*.` など | `+` `*` |
| 可変性 | なし（束縛のみ） | `let mut` |
| return | 基本書かない（最後の式） | `return` 可 |
| 型変換 | 明示的（`int.to_float`） | `as` など |
