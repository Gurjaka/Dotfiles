{inputs, ...}: {
  flake.nixosModules.qtile = {
    pkgs,
    lib,
    font,
    ...
  }: let
    qtileApp = import ../../../../wrapped/qtile.nix {inherit pkgs inputs font;};

    qtileExtrasFlake = pkgs.python3Packages.qtile-extras.overridePythonAttrs {
      src = inputs.qtile-extras-flake.outPath;
      doCheck = false;
      patches = [];
    };
  in {
    services.xserver.windowManager.qtile = {
      enable = true;
      package = qtileApp.wrapper pkgs null;
      extraPackages = ps: [qtileExtrasFlake];
    };

    # Symlink Qtile config files to $XDG_CONFIG_DIRS/qtile
    environment.etc = let
      srcFiles = builtins.attrNames (
        lib.filterAttrs (name: type: type == "regular") (builtins.readDir ./src)
      );
    in
      lib.listToAttrs (map (name: {
          name = "xdg/qtile/${name}";
          value.source = ./src/${name};
        })
        srcFiles);
  };
}
