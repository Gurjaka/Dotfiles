{
  flake.homeModules.alacritty = {font, ...}: {
    programs.alacritty = {
      enable = true;

      settings = {
        env.TERM = "xterm-256color";

        window.padding = {
          x = 20;
          y = 20;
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
          italic = {
            family = font;
            style = "Italic";
          };
          bold_italic = {
            family = font;
            style = "Bold Italic";
          };
        };

        # For juna testing
        colors.primary = {
          background = "#e5e9f0";
          foreground = "#2e3440";
        };
      };
    };
  };

  perSystem = {
    pkgs,
    lib,
    font,
    junaWrappers,
    myApps,
    ...
  }: let
    userConfigFile = pkgs.writeText "alacritty.toml" ''
      [env]
      TERM = "xterm-256color"

      [font]
      size = 13

      [font.bold]
      family = "${font}"
      style = "Bold"

      [font.bold_italic]
      family = "${font}"
      style = "Bold Italic"

      [font.italic]
      family = "${font}"
      style = "Italic"

      [font.normal]
      family = "${font}"
      style = "Medium"

      [window.padding]
      x = 20
      y = 20
    '';

    spec = myApps.alacritty // {userConfigPath = "${userConfigFile}";};
  in {
    packages.alacritty = pkgs.symlinkJoin {
      name = "alacritty-juna";
      paths = [pkgs.alacritty];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/alacritty \
          --run '${junaWrappers.mkShim spec}' \
          ${lib.escapeShellArgs (junaWrappers.getFlags spec)}
      '';
    };
  };
}
