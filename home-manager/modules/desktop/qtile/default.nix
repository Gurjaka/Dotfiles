{
  colorscheme,
  junaTheme,
  font,
  ...
}: {
  home.file.qtile_configs = {
    source = ./src;
    target = ".config/qtile";
    recursive = true;
  };
  home.file.theme = {
    text = ''
      colors = {
      		"font": "${font}",
      		"theme": "${colorscheme}",
      		"base00": "${junaTheme.colors.base00}",
      		"base01": "${junaTheme.colors.base01}",
      		"base02": "${junaTheme.colors.base02}",
      		"base03": "${junaTheme.colors.base03}",
      		"base04": "${junaTheme.colors.base04}",
      		"base05": "${junaTheme.colors.base05}",
      		"base06": "${junaTheme.colors.base06}",
      		"base07": "${junaTheme.colors.base07}",
      		"base08": "${junaTheme.colors.base08}",
      		"base09": "${junaTheme.colors.base09}",
      		"base10": "${junaTheme.colors.base10}",
      		"base11": "${junaTheme.colors.base11}",
      		"base12": "${junaTheme.colors.base12}",
      		"base13": "${junaTheme.colors.base13}",
      		"base14": "${junaTheme.colors.base14}",
      		"base15": "${junaTheme.colors.base15}",
      }
    '';
    target = ".config/qtile/theme.py";
  };
}
