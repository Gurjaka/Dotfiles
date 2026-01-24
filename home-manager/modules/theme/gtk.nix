{
  config,
  font,
  ...
}: {
  dconf.enable = true;

  gtk = {
    enable = true;

    gtk3 = {
      bookmarks = let
        home = config.home.homeDirectory;
      in [
        "file://${home}/Documents"
        "file://${home}/Dotfiles"
        "file://${home}/Downloads"
        "file://${home}/Dev"
        "file://${home}/Music"
      ];
    };

    font = {
      name = font;
      size = 12;
    };
  };
}
