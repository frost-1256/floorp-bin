# floorp-bin

[Floorp](https://floorp.app/) の公式バイナリを Nix で使うための flake。
nixpkgs から `floorp-bin` が削除されたため、削除前の定義 (`pkgs/by-name/fl/floorp-bin-unwrapped` と
`all-packages.nix` の `wrapFirefox` 呼び出し) を引き継いでいる。

## 使い方

```nix
{
  inputs.floorp-bin.url = "github:frost-1256/floorp-bin";
  inputs.floorp-bin.inputs.nixpkgs.follows = "nixpkgs";
}
```

- パッケージ: `inputs.floorp-bin.packages.${system}.floorp-bin` (`default` も同じ)
- overlay: `inputs.floorp-bin.overlays.default` で `pkgs.floorp-bin` / `pkgs.floorp-bin-unwrapped`

対応 system: x86_64-linux / aarch64-linux / aarch64-darwin

## 更新

```sh
./update.sh   # GitHub の最新リリースから sources.json を書き換える
```

## ライセンス

パッケージ定義は nixpkgs 由来 (MIT)。Floorp 本体は MPL-2.0 / MIT。
