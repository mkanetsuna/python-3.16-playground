# Python 3.16 Playground

Apple Silicon Mac で CPython 3.16.0a3 を試すための Nix 開発環境。

初回は CPython をソースからビルド。

## 使い方

```sh
just version
just run
just run regular_expressions
just repl
```

- `just run`: [None 合体演算子](examples/none_coalescing.py) を実行

  `0 ?? 100` は `0`、`0 or 100` は `100`

- `just run regular_expressions`: [正規表現の集合差](examples/regular_expressions.py) 。母音を除きます。
- サンプルを追加するには？:

  `examples/名前.py` を作り、`just run 名前` を実行

just がない場合は以下のコマンドでも試せます。開発シェルは `exit` で終了できます。

```sh
nix develop path:.
python examples/none_coalescing.py
```
