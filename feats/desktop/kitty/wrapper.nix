{
  pkgs,
  lib,
  junaWrappers,
  myApps,
}: let
  userConfigFile = pkgs.writeText "kitty.conf" ''
    confirm_os_window_close 0
    cursor_trail 1
    env LS_COLORS=1
    font_family JetBrainsMono Nerd Font
    font_size 13
    tab_bar_style powerline
    tab_powerline_style round
    text_composition_strategy legacy
    window_padding_width 15
    shell_integration no-rc
  '';

  spec = myApps.kitty // {userConfigPath = "${userConfigFile}";};
in
  pkgs.symlinkJoin {
    name = "kitty-juna";
    paths = [pkgs.kitty];
    buildInputs = [pkgs.makeWrapper];
    postBuild = ''
      wrapProgram $out/bin/kitty \
        --run '${junaWrappers.mkShim spec}' \
        ${lib.escapeShellArgs (junaWrappers.getFlags spec)} \
    '';
  }
