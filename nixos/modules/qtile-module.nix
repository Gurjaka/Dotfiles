{
  inputs,
  pkgs,
  ...
}: let
  qtile-extras-flake = pkgs.python3Packages.qtile-extras.overridePythonAttrs (oldAttrs: {
    src = inputs.qtile-extras-flake.outPath;
    doCheck = false;
    patches = [];
  });
in {
  services.xserver.windowManager.qtile = {
    enable = true;
    package = inputs.qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;
    extraPackages = ps: [qtile-extras-flake];
  };
}
