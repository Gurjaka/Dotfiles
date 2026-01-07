{
  inputs,
  pkgs,
  junaTheme,
  font,
  ...
}: {
  xdg.configFile."pretty/config.toml".text = ''
    [font]
    family = "${font}"
    size = 16

    [window]
    pad_x = 25
    pad_y = 25

    [palette]
    background = "${junaTheme.colors.base01}FF"
    color0 = "${junaTheme.colors.base05}FF"
    color1 = "${junaTheme.colors.base11}FF"
    color2 = "${junaTheme.colors.base14}FF"
    color3 = "${junaTheme.colors.base13}FF"
    color4 = "${junaTheme.colors.base09}FF"
    color5 = "${junaTheme.colors.base15}FF"
    color6 = "${junaTheme.colors.base08}FF"
    color7 = "${junaTheme.colors.base07}FF"
    color8 = "${junaTheme.colors.base03}FF"
    color9 = "${junaTheme.colors.base11}FF"
    color10 = "${junaTheme.colors.base14}FF"
    color11 = "${junaTheme.colors.base13}FF"
    color12 = "${junaTheme.colors.base09}FF"
    color13 = "${junaTheme.colors.base15}FF"
    color14 = "${junaTheme.colors.base07}FF"
    color15 = "${junaTheme.colors.base06}FF"
  '';

  # home.packages = [
  #   inputs.pretty.packages.${pkgs.stdenv.hostPlatform.system}.default
  # ];
}
