# アーキテクチャ

## 原則

フレームワークに依存するときは、素直にその文化に従う。
そのかわり一度依存すると離れにくくなるので、採用は慎重に決める。

## フォルダ

![利用者の操作が ui・usecases・ports の順に呼ばれ、adapters と fakes が ports を実装する図](./layers.svg)

![フレーバーごとに通るフォルダを線で描いた図](./flavors.svg)

| フォルダ | 種類 | 役割 |
| --- | --- | --- |
| `ui` | 受付 | 画面。usecases を呼ぶ |
| `usecases` | 処理 | アプリの操作単位。外とは ports を通してやりとりする |
| `ports` | 処理 | usecases が外に求めるもの。機能で分け、`…Port` と名付ける |
| `domain` | 処理 | 型と純粋関数。何も呼ばない |
| `adapters/<外部>` | 外部接続 | 外部ごとに 1 つ。その外部で満たせるポートを実装する |
| `fakes` | 外部接続 | 外部につながずにポートを実装する |
| `di.dart` | 組み立て | フレーバーごとに実装を選び、起動時にポートへ渡す |

- 依存は `ui → usecases → ports` の一方向。`domain` はどこからでも使える
- 技術の名前 (Firebase など) はポートの名前に入れない。外部の名前は `adapters/<外部>` にだけ出す
- `usecases`・`ports`・`domain` は Flutter を読まない。usecases の Riverpod は Dart だけで動く `riverpod` を使う
- すべてを読み込むのは `di.dart` だけ

図は `diagrams.dart` のデータから作る。直したら `dart run docs/architecture/diagrams.dart` を実行する。

## Container / Presentational

| 分類 | 種類 | フォルダ |
| --- | --- | --- |
| Container | App, Router, Page, Observer | `ui/containers` |
| Presentational | Layout, View, Button | `ui/presentationals` |

- Presentational は Riverpod も usecases も読まない。受け取った値と callback だけで描く
- 余白などの決まりは `ui/theme` に置く

## データ名

domain の型は業務の言葉で名付ける (接頭辞・接尾辞はいらない)。その値を外部とやり取りするときや、アプリの中で役割を持たせるときは、役割を名前で示す。

### 外部とやり取りするとき (ports・adapters)

- `Get*`, `Post*`, `Put*`, `Patch*`, `Delete*` の後ろに対象を付ける。対象は 1 件なら単数、複数なら複数 (`GetTodos`・`PostTodo`)。動詞だけで言えない操作は最後に付ける (`PostTodosImport`)
- `*Request`, `*Response`, `*Payload`, `*Data`, `*Record`

### アプリの中で扱うとき (domain・usecases)

| 名前 | 意味 |
| --- | --- |
| `*Config` | ソースコード上で静的に決める設定値。主に開発者が決める |
| `*Settings` | アプリ上で動的に決める設定値。主にユーザーが決める |
| `*Input`, `*Output` | 操作に渡す値と、操作が返す値 |
| `*Draft` | ユーザーが編集中で、まだ保存していない値 |
| `*Event` | 起きたこと |
| `*Error` | 投げる失敗 |
| `*Problem` | 値として返す失敗 |
| `*Result` | 成功 (`*Output`) か失敗 (`*Problem`) のどちらか |
