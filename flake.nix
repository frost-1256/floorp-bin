{
  description = "Floorp (公式バイナリ版) — nixpkgs から削除された floorp-bin を引き継いだもの";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable-small";

  outputs =
    { self, nixpkgs }:
    let
      # sources.json にバイナリがある system だけ
      systems = builtins.attrNames (builtins.fromJSON (builtins.readFile ./sources.json)).sources;
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      overlays.default = final: _prev: {
        floorp-bin-unwrapped = final.callPackage ./package.nix { };
        # nixpkgs 削除前の all-packages.nix と同じ包み方
        floorp-bin = final.wrapFirefox final.floorp-bin-unwrapped { pname = "floorp-bin"; };
      };

      packages = forAllSystems (
        pkgs:
        let
          unwrapped = pkgs.callPackage ./package.nix { };
        in
        {
          floorp-bin-unwrapped = unwrapped;
          floorp-bin = pkgs.wrapFirefox unwrapped { pname = "floorp-bin"; };
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.floorp-bin;
        }
      );
    };
}
