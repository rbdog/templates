# アーキテクチャ

## 原則

フレームワークに依存するときは、素直にその文化に従う。
そのかわり一度依存すると離れにくくなるので、採用は慎重に決める。

## Container / Presentational

| 分類 | 種類 |
| --- | --- |
| Container | App, Router, Page, Observer |
| Presentational | Layout, View, Button |

## データ名

### Ports & Adapters

- `Get*`, `Post*`, `Patch*`, `Delete*`
- `*Request`, `*Response`, `*Payload`, `*Data`, `*Record`

### Domain, Usecases

| 名前 | 意味 | 主に決める人 |
| --- | --- | --- |
| `*Config` | ソースコード上で静的に決める設定値 | 開発者 |
| `*Settings` | アプリ上で動的に決める設定値 | ユーザー |
