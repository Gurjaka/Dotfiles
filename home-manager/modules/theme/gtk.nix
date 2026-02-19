{
  homePath,
  font,
  ...
}: {
  dconf.enable = true;

  gtk = {
    enable = true;

    gtk3 = {
      bookmarks = [
        "file://${homePath}/Documents"
        "file://${homePath}/Dotfiles"
        "file://${homePath}/Downloads"
        "file://${homePath}/Dev"
        "file://${homePath}/Music"
      ];
    };

    font = {
      name = font;
      size = 12;
    };
  };
}
