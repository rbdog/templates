# ロードマップ

`flutter_mobile_app` を [アーキテクチャ](./architecture/README.md) の方針に揃える。

## UI

- [ ] `ui/` のフォルダ分けを Container / Presentational に揃える
- [ ] Container の名前を App / Router / Page / Observer に揃える
  - `*Container`, `*Shell`, `MobileSimulatorView`
- [ ] Presentational の名前を Layout / View / Button に揃える
  - `ErrorUnknownPage`, `ErrorBadProgramPage`, `*Dialog`, `*Banner`, `*Tile`, `*Form`, `*Text`, `*Image`, `Gap`, `MyTextField`

## Ports & Adapters

- [ ] `Dto*` を `*Response` / `*Data` などに改め、フィールド名を Dart の命名に揃える

## Domain / Usecases

- [ ] `ExampleRecord` を `*Record` 以外の名前にする
- [ ] `AppVerConfig`, `AppMaintConfig` の名前を見直す (Remote Config から動的に取得するため Config に当てはまらない)
