{
  pkgs,
  lib,
  username,
  junaAllThemes,
  font,
  colorscheme,
  ...
}: {
  programs.nati = {
    enable = true;
    user = username;
    colorscheme = colorscheme;
    themes =
      lib.mapAttrs (
        _: theme:
          (removeAttrs theme ["nvim" "helix" "message"])
          // {
            extra = {inherit (theme) nvim helix;};
            cursor = {
              package = pkgs.nordzy-cursor-theme;
              name = "Nordzy-cursors";
              size = 24;
            };

            font = {
              name = font;
              size = 12;
            };
          }
      )
      junaAllThemes;
  };
}
