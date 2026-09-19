{
  flake.nixosModules.nati-custom = {
    pkgs,
    lib,
    username,
    junaAllThemes,
    font,
    ...
  }: {
    programs.nati = {
      enable = true;
      user = username;
      colorscheme = "nord";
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
  };
}
