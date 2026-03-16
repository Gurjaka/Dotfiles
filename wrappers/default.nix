{
  pkgs,
  lib,
  junaAppSpecs,
  junaAllThemes,
  junaWrappers,
  ...
}: let
  myApps = {
    inherit
      (junaAppSpecs)
      # alacritty
      # foot
      # kitty
      # btop
      # helix
      ;
  };

  myThemePkgs =
    lib.mapAttrs (
      name: themeObj:
        junaWrappers.mkThemeDerivation name myApps themeObj
    )
    junaAllThemes;

  wrappedApps =
    lib.mapAttrsToList (
      name: spec:
        import ./${name}.nix {inherit lib pkgs junaWrappers myApps;}
    )
    myApps;
in {
  environment.systemPackages =
    wrappedApps
    ++ [
      (junaWrappers.mkSwitcher {
        inherit pkgs;
        junaThemePkgs = myThemePkgs;
        appSpecs = myApps;
      })
    ];
}
