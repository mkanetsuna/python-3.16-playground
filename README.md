# Python 3.16 Playground

Apple Silicon Mac で CPython 3.16.0a3 を試すための Nix 開発環境です。
初回は CPython をソースからビルドします。

## 使い方

Nix（Flakes 有効）と just が使える環境で、リポジトリのルートから実行します。

```sh
just version
just run
just run regular_expressions
just repl
```

- `just run` は [None 合体演算子](examples/none_coalescing.py) の例を実行します。
  `0 ?? 100` は `0`、`0 or 100` は `100` になります。
- `just run regular_expressions` は [正規表現の集合差](examples/regular_expressions.py) で母音を除きます。
- サンプルを追加するには `examples/名前.py` を作り、`just run 名前` を実行します。

just がない場合は以下のコマンドでも試せます。開発シェルは `exit` で終了できます。

```sh
nix develop path:.
python examples/none_coalescing.py
```

## 環境について

Git の SHA-256 形式を読み込めない Nix でも使えるように、`path:.` を指定しています。
この指定では Git の管理対象外のファイルも Nix ストアにコピーされるため、秘密情報はリポジトリの外に置いてください。

flake.lock で固定した nixpkgs の python316 は a1 です。
[公式の a3 ソース](https://www.python.org/downloads/release/python-3160a3/) に切り替え、
a3 に適用できない venv の権限パッチと MIME 定義のパッチを除外しています。
MIME 定義の探索には CPython 標準の設定を使います。

[PEP 824](https://peps.python.org/pep-0824/) · [Python 3.16 の変更点](https://docs.python.org/3.16/whatsnew/3.16.html)
