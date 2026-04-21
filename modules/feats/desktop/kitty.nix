{
  flake.homeModules.kitty = {font, ...}: {
    programs.kitty = {
      enable = true;
      environment = {
        "LS_COLORS" = "1";
      };
      font = {
        name = font;
        size = 13;
      };
      settings = {
        text_composition_strategy = "legacy";
        cursor_trail = 1;
        tab_bar_style = "powerline";
        tab_powerline_style = "round";

        window_padding_width = 15;
        confirm_os_window_close = 0;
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
    userConfigFile = pkgs.writeText "kitty.conf" ''
      confirm_os_window_close 0
      cursor_trail 1
      env LS_COLORS=1
      font_family ${font}
      font_size 13
      tab_bar_style powerline
      tab_powerline_style round
      text_composition_strategy legacy
      window_padding_width 15
      shell_integration no-rc
    '';

    spec = myApps.kitty // {userConfigPath = "${userConfigFile}";};
  in {
    packages.kitty = pkgs.symlinkJoin {
      name = "kitty-juna";
      paths = [pkgs.kitty];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/kitty \
          --run '${junaWrappers.mkShim spec}' \
          ${lib.escapeShellArgs (junaWrappers.getFlags spec)} \
      '';
    };
  };
}
