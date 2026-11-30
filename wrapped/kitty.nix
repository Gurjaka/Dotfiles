{
  lib,
  font,
  ...
}: {
  programs.nati.apps.kitty = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrapThemed {
        name = "kitty";
        pkg = pkgs.kitty;
        bin = "kitty";
        configFile = "kitty.conf";
      };
    templates = palette: {
      "kitty.conf".content =
        lib.generators.toKeyValue {
          mkKeyValue = lib.generators.mkKeyValueDefault {
            mkValueString = v:
              if v == true
              then "yes"
              else if v == false
              then "no"
              else toString v;
          } " ";
        } {
          confirm_os_window_close = 0;
          cursor_trail = 1;
          font_family = font;
          font_size = 13;
          tab_bar_style = "powerline";
          tab_powerline_style = "round";
          text_composition_strategy = "legacy";
          window_padding_width = 15;
          shell_integration = "no-rc";

          active_tab_background = palette.base02;
          active_tab_foreground = palette.base06;
          inactive_tab_background = palette.base03;
          inactive_tab_foreground = palette.base05;

          foreground = palette.base05;
          background = palette.base00;
          selection_foreground = palette.base01;
          selection_background = palette.base07;
          url_color = palette.base09;
          cursor = palette.base08;

          color0 = palette.base01;
          color8 = palette.base03;

          color1 = palette.base11;
          color9 = palette.base11;

          color2 = palette.base14;
          color10 = palette.base14;

          color3 = palette.base13;
          color11 = palette.base13;

          color4 = palette.base09;
          color12 = palette.base09;

          color5 = palette.base15;
          color13 = palette.base15;

          color6 = palette.base08;
          color14 = palette.base07;

          color7 = palette.base05;
          color15 = palette.base06;
        }
        + "\nenv LS_COLORS=1\n";
    };

    onSwitch = ''
      pkill -USR1 -u "$(id -u)" -f kitty 2>/dev/null || true
    '';
  };
}
