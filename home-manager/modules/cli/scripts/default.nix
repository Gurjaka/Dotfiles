{
  pkgs,
  lib,
  colorscheme,
  config,
  flakePath,
  homePath,
  junaDir,
  junaAllThemes,
  junaTheme,
  user,
  ...
}: {
  home.packages = let
    dir = ./.;
    files = builtins.attrNames (builtins.readDir dir);

    nixFiles =
      builtins.filter (
        name:
          builtins.match ".*\\.nix" name
          != null
          && name != "default.nix"
      )
      files;

    importFile = file:
      import (dir + "/${file}") {
        inherit
          pkgs
          lib
          colorscheme
          config
          flakePath
          homePath
          junaDir
          junaAllThemes
          junaTheme
          user
          ;
      };

    packages = map importFile nixFiles;
  in
    packages;
}
