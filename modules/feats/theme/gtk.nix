{
  flake.homeModules.gtk = {
    font,
    homePath,
    ...
  }: {
    dconf.enable = true;

    gtk = {
      enable = true;

      gtk3 = {
        bookmarks = [
          "file://${homePath}/documents"
          "file://${homePath}/dotfiles"
          "file://${homePath}/downloads"
          "file://${homePath}/dev"
          "file://${homePath}/music"
        ];
      };

      font = {
        name = font;
        size = 12;
      };
    };
  };
}
