{
  nixpkgs,
  lib,
}: let
  supportedSystems = [
    "x86_64-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ];
in rec {
  forAllSystems = f: lib.genAttrs supportedSystems (system: f nixpkgs.legacyPackages.${system});

  importFrom = dir: names:
    map (n: let
      file = dir + "/${n}.nix";
    in
      if builtins.pathExists file
      then file
      else dir + "/${n}")
    names;

  featureModules = feats:
    lib.concatLists
    (lib.mapAttrsToList
      (dir: names: importFrom (./modules/feats + "/${dir}") names)
      feats);
}
