# Gleam 入門 学習ゴール

## 背景

- Gleam は未経験
- 経験: C++ / TypeScript / JavaScript / Rust（AtCoder B レベル）
- Rust の `Result` / `Option` / `match` はほぼ忘れているが、関数型スタイルへの抵抗はない
- 実行ターゲット: Erlang（デフォルト / BEAM 寄り）で進める
- 学習ペース: 1日30分目安

## 今回のゴール

> **6〜8週間（1日30分目安）で、Gleamの基礎を学びながらExercismで定着し、テスト付きの小さなCLIツール（ミニTODO CLI）を1つ完成させる。余裕があればBEAM actorの最小例に触れる。**

## ゴール構成

| 種別 | ゴール | 状態 |
|---|---|---|
| メイン | テスト付きミニTODO CLIを完成させる | 進行中 |
| サブ | Exercism Gleam track の基礎問題を厳選して定着する | 未着手 |
| ストレッチ | BEAM の process / actor の最小例を動かす | 未着手 |

## 完了条件（Definition of Done）

### メイン（ミニTODO CLI）

- [x] `gleam new` / `gleam run` / `gleam test` で開発・実行・テストできる
- [x] `case`、カスタム型、`Result` / `Option`、モジュール分割を使っている
- [ ] CLI の主要処理にテストがある（正常系 + エラー系）
- [ ] README に実行方法と学んだことが書かれている

### サブ（Exercism）

- [ ] 基礎問題を 5〜10問 厳選して取り組む
- [ ] 「解けた」だけでなく、型 / パターン / `Result` の使い方を説明できる

### ストレッチ（BEAM actor）

- [ ] メッセージを受けて状態を更新する最小の actor/process 例を動かす

## マイルストーン

| ID | フェーズ | 目安 | 内容 | 完了の目印 |
|---|---|---:|---|---|
| M0 | 環境構築 | 1〜2日 | Gleam / Erlang 導入、エディタ設定、`gleam new` | Hello world が `gleam run` できる |
| M1 | 基礎文法 | 1〜2週間 | Language Tour（Basics〜Data types 中心） | `case` / custom type / `Result` / list を読んで書ける |
| M2 | 定着演習 | 1〜2週間 | Exercism 厳選 + 小演習 | `Result` / `Option` を使った関数を自力で書ける |
| M3 | CLI制作 | 2〜3週間 | ミニTODO CLI の設計・実装・テスト | メインDoDを満たす |
| M4 | BEAM体験 | 任意 3〜5日 | actor/process 最小例 | メッセージ駆動の小例が動く |

## M3 ミニTODO CLI のMVP案

スコープを小さく保つため、最初は以下をMVPとする。

- コマンド例: `add <text>`, `list`, `done <id>`
- データ保存: ローカルファイル1つ（形式は実装時に決定。例: JSON/テキスト）
- エラー処理: 不正な引数、存在しないID、ファイル読み書き失敗などを `Result` で扱う
- テスト: コアロジック（パース、状態更新、表示用整形など）を優先してテストする

### MVP後の拡張候補（余裕があれば）

- `delete <id>`
- 未完了/完了フィルタ
- 永続化形式の改善
- CLI引数パースの整理

## 教材ルート

1. [Gleam Language Tour](https://tour.gleam.run/) - 主教材
2. [Gleam Documentation / Writing Gleam](https://gleam.run/documentation/) - ツール・プロジェクト構成
3. [Exercism Gleam Track](https://exercism.org/tracks/gleam) - 定着演習（厳選）
4. [gleam_stdlib](https://hexdocs.pm/gleam_stdlib/) - 実装時のリファレンス
5. [Learn OTP with Gleam](https://github.com/bcpeinhardt/learn_otp_with_gleam) - ストレッチ（M4）

## 次のアクション

- [x] M0: Gleam / Erlang の開発環境をセットアップする
- [x] M0: `tutorial-gleam` 内で Gleam プロジェクトを作成し、`gleam run` / `gleam test` を確認する
- [x] M1: Language Tour の Basics を進め、Rust/Gleam の違いメモを残す（`notes/m1-basics.md`）
- [x] M1: データ型・`case`・`Result` / `Option`・List を実装し、正常系＋エラー系のテストを書く（`hello/src/m1/data_types.gleam`）
- [x] M3: `count_done` / `format_todos` を実装し、テストを追加する
- [x] M3: `parse_id` を実装し、正常系＋エラー系のテストを追加する
- [x] M3: `argv` を導入し、`parse_command` でコマンドをパースする（`add` / `list` / `done`）
- [x] M3: `Outcome` 型と `execute` を実装し、コマンドを実際の処理に振り分ける
- [x] M3: `parse_command` / `execute` の正常系＋エラー系テストを追加する
- [x] M3: `main` をパース → 実行 → メッセージ表示につなぐ
- [ ] M2: Exercism Gleam track から基礎問題を 1〜2 問解き、型 / パターン / `Result` の使い方を説明する
- [ ] M3: 永続化（ローカルファイルへの保存・読み込み）を作る
- [ ] M3: README に実行方法と学んだことを書く

## 進捗メモ

- M1: 基礎文法とコアロジック（`data_types.gleam`）は完了。
- M3: CLI 層は `argv` → `parse_command` → `execute` → `main` まで接続済み。`add` / `list` / `done` が動作する。
- 現状の制約: 実行ごとに状態がリセットされる（永続化が未実装）。`list` は常に空。
- 次: `storage.gleam` で `encode_todos` / `decode_todos` を実装し、`main` から読み書きする。
