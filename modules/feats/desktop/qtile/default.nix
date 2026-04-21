{
  self,
  inputs,
  ...
}: {
  flake = {
    nixosModules.qtile = {pkgs, ...}: let
      qtileFlake = inputs.qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;
      qtileExtrasFlake = pkgs.python3Packages.qtile-extras.overridePythonAttrs {
        src = inputs.qtile-extras-flake.outPath;
        doCheck = false;
        patches = [];
      };
    in {
      services.xserver.windowManager.qtile = {
        enable = true;
        package = qtileFlake.overrideAttrs (oldAttrs: {
          disabledTests = oldAttrs.disabledTests ++ ["test_net"];
          dontUsePytestCheck = "please dont";
        });
        extraPackages = ps: [qtileExtrasFlake];
      };
    };

    homeModules.qtile = {
      lib,
      font,
      junaTheme,
      ...
    }:
    # Recursive option can be pretty slow
    # Why don't we define files to link ourselves?
    let
      srcDir = ./src;

      srcFiles =
        lib.filterAttrs
        (name: type: name != "theme.py" && type == "regular")
        (builtins.readDir srcDir);

      staticFiles =
        lib.mapAttrs'
        (name: type: lib.nameValuePair "qtile/${name}" {source = "${srcDir}/${name}";})
        srcFiles;

      dynamicFiles = {
        "qtile/theme.py".text = ''
          colors = {
          	 "font": "${font}",
          	 "theme": "${self.colorscheme}",
          	 "base00": "${junaTheme.colors.base00}",
          	 "base01": "${junaTheme.colors.base01}",
          	 "base02": "${junaTheme.colors.base02}",
          	 "base03": "${junaTheme.colors.base03}",
          	 "base04": "${junaTheme.colors.base04}",
          	 "base05": "${junaTheme.colors.base05}",
          	 "base06": "${junaTheme.colors.base06}",
          	 "base07": "${junaTheme.colors.base07}",
          	 "base08": "${junaTheme.colors.base08}",
          	 "base09": "${junaTheme.colors.base09}",
          	 "base10": "${junaTheme.colors.base10}",
          	 "base11": "${junaTheme.colors.base11}",
          	 "base12": "${junaTheme.colors.base12}",
          	 "base13": "${junaTheme.colors.base13}",
          	 "base14": "${junaTheme.colors.base14}",
          	 "base15": "${junaTheme.colors.base15}",
          }
        '';
      };

      assets."qtile/assets".source = ./src/assets;
    in {
      xdg.configFile = staticFiles // dynamicFiles // assets;
    };
  };
}
