{
  pkgs,
  lib,
  config,
  colorscheme,
  shell,
  ...
}: {
  juna = {
    enable = true;
    theme = colorscheme;

    wallpapers = {
      enable = true;
      installAllCollections = true;
    };

    desktop.gtk = {
      enable = true;
      installAllThemes = true;
    };

    cli = {
      btop.enable = true;

      helix.enable = true;

      nvim = {
        enable = true;
        installAllThemes = true;
        themeAutoReload = true;
      };
    };

    desktop = {
      alacritty = {
        enable = true;
        forceJunaOverride = true;
      };

      flameshot.enable = true;

      foot = {
        enable = true;
        liveThemeReload = true;
        userShell = "${pkgs.${shell}}/bin/${shell}";
      };

      fuzzel.enable = true;

      ghostty = {
        enable = lib.mkIf config.programs.ghostty.enable true;
        installAllThemes = true;
        liveThemeReload = true;
      };

      kitty.enable = true;

      zathura.enable = true;
    };
  };
}
