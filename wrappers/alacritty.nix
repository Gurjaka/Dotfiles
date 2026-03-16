{
  pkgs,
  lib,
  junaWrappers,
  myApps,
}: let
  userConfigFile = pkgs.writeText "alacritty.toml" ''
    [env]
    TERM = "xterm-256color"

    [font]
    size = 13

    [font.bold]
    family = "JetBrainsMono Nerd Font"
    style = "Bold"

    [font.bold_italic]
    family = "JetBrainsMono Nerd Font"
    style = "Bold Italic"

    [font.italic]
    family = "JetBrainsMono Nerd Font"
    style = "Italic"

    [font.normal]
    family = "JetBrainsMono Nerd Font"
    style = "Medium"

    [window.padding]
    x = 20
    y = 20
  '';

  spec = myApps.alacritty // {userConfigPath = "${userConfigFile}";};
in
  pkgs.symlinkJoin {
    name = "alacritty-juna";
    paths = [pkgs.alacritty];
    buildInputs = [pkgs.makeWrapper];
    postBuild = ''
      wrapProgram $out/bin/alacritty \
        --run '${junaWrappers.mkShim spec}' \
        ${lib.escapeShellArgs (junaWrappers.getFlags spec)}
    '';
  }
