# AI1411 Homebrew tap

## Blood CLI ツール

Apple Silicon 搭載の macOS 15 以降が対象です。Xcode Command Line Tools と Homebrew が必要です。

必要なツールだけを選んでインストールできます。

```sh
brew install ai1411/tap/repodna
brew test ai1411/tap/repodna
```

10件をまとめてインストールする場合は次のコマンドを実行します。

```sh
brew install ai1411/tap/{repodna,ctx,after,portly,mockly,devtime,envdiff,gitscope,race,codeweight}
```

| ツール | 用途 |
| --- | --- |
| [repodna](https://github.com/AI1411/repodna) | 重複・循環依存を調べる |
| [ctx](https://github.com/AI1411/ctx) | AI に渡すコードを予算内にまとめる |
| [after](https://github.com/AI1411/after) | コマンド前後のファイル変化を確認する |
| [portly](https://github.com/AI1411/portly) | ローカルの待受ポートを調べる |
| [mockly](https://github.com/AI1411/mockly) | JSON や OpenAPI の例からローカル API を起動する |
| [devtime](https://github.com/AI1411/devtime) | 開発時間を見積もる |
| [envdiff](https://github.com/AI1411/envdiff) | 設定値を伏せて環境変数を比較する |
| [gitscope](https://github.com/AI1411/gitscope) | 同時に変更されるファイルを調べる |
| [race](https://github.com/AI1411/race) | コマンドを並列実行・計測する |
| [codeweight](https://github.com/AI1411/codeweight) | npm 依存のサイズを調べる |

10件とも Python 3.13 を Homebrew で共有します。Blood 0.0.26 はビルド時にのみ使用します。
repodna、ctx、codeweight は Tree-sitter と TypeScript 文法、mockly は PyYAML を各ツール内に展開します。
ユーザーの Python 環境への pip インストールは不要です。

## 端末の画面ツール

```sh
brew install ai1411/tap/devdeck
```

| ツール | 用途 |
| --- | --- |
| [devdeck](https://github.com/AI1411/devdeck) | 開発用のプロセス、ログ、テスト、Webhook、DB を1画面で扱う |

対象の環境は上の CLI ツールと同じです。Blood 0.0.26 はビルド時にのみ使用し、Python は使いません。

## その他

- [pps](https://github.com/AI1411/portpeek) は独立した既存の Formula です。
