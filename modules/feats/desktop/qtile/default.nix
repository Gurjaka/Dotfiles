{inputs, ...}: {
  flake.nixosModules.qtile = {
    pkgs,
    lib,
    ...
  }: let
    qtileFlake = inputs.qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;

    qtileNoTests = qtileFlake.overrideAttrs (oldAttrs: {
      disabledTests = oldAttrs.disabledTests ++ ["test_net"];
      dontUsePytestCheck = "please dont";
      postInstall = ''
        install resources/qtile.desktop -Dt $out/share/xsessions
        install resources/qtile-wayland.desktop -Dt $out/share/wayland-sessions
      '';
    });

    qtileExtrasFlake = pkgs.python3Packages.qtile-extras.overridePythonAttrs {
      src = inputs.qtile-extras-flake.outPath;
      doCheck = false;
      patches = [];
    };
  in {
    services.xserver.windowManager.qtile = {
      enable = true;
      package = qtileNoTests;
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
