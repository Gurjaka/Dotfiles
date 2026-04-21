{
  flake.homeModules.parfait = {
    lib,
    config,
    font,
    junaTheme,
    ...
  }: let
    cfg = config.parfait;

    mkParfaitCss =
      (import ./_userchrome.nix {
        inherit font junaTheme;
      }).mkParfaitCss;
    mkParfaitContent =
      (import ./_usercontent.nix {
        inherit font junaTheme;
      }).mkParfaitContent;
    mkParfaitSettings = (import ./_usersettings.nix).mkParfaitSettings;

    browserConfig = browser:
      lib.mkIf (cfg.${browser}) (
        lib.mkMerge [
          (mkParfaitCss browser cfg.user)
          (mkParfaitContent browser cfg.user)
          (mkParfaitSettings browser cfg.user)
        ]
      );
  in {
    options.parfait = {
      enable = lib.mkEnableOption "Parfait theme for Firefox/Librewolf";

      user = lib.mkOption {
        type = lib.types.str;
        default = config.home.username;
      };

      firefox = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };

      librewolf = lib.mkOption {
        type = lib.types.bool;
        default = false;
      };
    };

    config = lib.mkIf (cfg.enable) (lib.mkMerge [
      (lib.mkIf cfg.firefox (browserConfig "firefox"))
      (lib.mkIf cfg.librewolf (browserConfig "librewolf"))
    ]);
  };
}
