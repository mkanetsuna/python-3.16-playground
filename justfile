default:
    @just --list

# 開発シェルに入る
shell:
    nix develop path:.

# Python のバージョンを確認する
version:
    @nix develop path:. -c python --version

# サンプルを実行する（引数を省略すると ??）
run name="none_coalescing":
    @nix develop path:. -c python "examples/{{name}}.py"

# Python の対話環境を起動する
repl:
    @nix develop path:. -c python

# Nix ファイルを整形する
fmt:
    nix run path:.#formatter.aarch64-darwin -- flake.nix
