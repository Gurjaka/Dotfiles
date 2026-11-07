{
  nixpkgs,
  lib,
}: let
  supportedSystems = [
    "x86_64-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ];
in {
  importFrom = dir: names: map (n: dir + "/${n}.nix") names;
  forAllSystems = f: lib.genAttrs supportedSystems (system: f nixpkgs.legacyPackages.${system});
}
