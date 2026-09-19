{
  pkgs,
  font,
  ...
}: let
  settingsFormat = pkgs.formats.toml {};

  alacrittyToml = palette: {
    window.padding = {
      x = 25;
      y = 25;
    };

    font = {
      size = 13;
      normal = {
        family = font;
        style = "Medium";
      };
      bold = {
        family = font;
        style = "Bold";
      };
      bold_italic = {
        family = font;
        style = "Bold Italic";
      };
      italic = {
        family = font;
        style = "Italic";
      };
    };

    colors = {
      normal = {
        black = palette.base02;
        blue = palette.base09;
        cyan = palette.base08;
        green = palette.base14;
        magenta = palette.base15;
        red = palette.base11;
        white = palette.base05;
        yellow = palette.base13;
      };

      bright = {
        black = palette.base03;
        blue = palette.base09;
        cyan = palette.base07;
        green = palette.base14;
        magenta = palette.base15;
        red = palette.base11;
        white = palette.base06;
        yellow = palette.base13;
      };

      primary = {
        background = palette.base00;
        foreground = palette.base05;
      };
    };
  };
in {
  programs.nati.apps.alacritty = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrapThemed {
        name = "alacritty";
        pkg = pkgs.alacritty;
        bin = "alacritty";
        configFlag = "--config-file";
        configFile = "alacritty.toml";
      };
    templates = palette: {
      "alacritty.toml".content =
        toString (builtins.readFile
          (settingsFormat.generate "alacritty.toml" (alacrittyToml palette)));
    };
    onSwitch = ''
      alacritty msg get-config
    '';
  };
}
