{inputs, ...}: {
  flake.nixosModules.scripts = {
    pkgs,
    lib,
    homePath,
    flakePath,
    junaAllThemes,
    hostname,
    colorscheme,
    ...
  }: let
    files = builtins.attrNames (builtins.readDir ./.);
    nixFiles = lib.filter (f: f != "default.nix" && lib.hasSuffix ".nix" f) files;
    args = {inherit inputs pkgs lib homePath flakePath colorscheme hostname junaAllThemes;};

    scripts = map (f: import (./. + "/${f}") args) nixFiles;
  in {
    environment.systemPackages = scripts;
  };
}
