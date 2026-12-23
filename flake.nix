{
  description = "Python 3.16 Playground";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};

      # nixpkgs の a1 には ?? がないため、CPython のソースを a3 に固定する。
      python =
        (pkgs.python316.override {
          # a1 向けの MIME 定義パッチを使わず、標準の探索先を使う。
          mimetypesSupport = false;
          sourceVersion = {
            major = "3";
            minor = "16";
            patch = "0";
            suffix = "a3";
          };
          hash = "sha256-ME+E+Y76227ldmuuZI1k3/F3nlNY3okti4cgFVBmqME=";
        }).overrideAttrs
          (old: {
            # a3 の venv はコピー元の読み取り専用モードを引き継がない。
            patches = builtins.filter (p: baseNameOf p != "virtualenv-permissions.patch") old.patches;
          });
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          python
          pkgs.just
        ];
      };

      formatter.${system} = pkgs.nixfmt-tree;
    };
}
