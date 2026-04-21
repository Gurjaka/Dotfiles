{
  flake.homeModules.fuzzel = {
    pkgs,
    font,
    ...
  }: {
    programs.fuzzel = {
      enable = true;
      settings = {
        main = {
          terminal = "${pkgs.foot}/bin/foot";
          font = font;
          prompt = ">> ";
          layer = "overlay";
          width = "40";
        };
        border = {
          radius = 0;
          width = 2;
        };
        dmenu = {
          exit-immediately-if-empty = "yes";
        };
        key-bindings = {
          delete-line-forward = "Control+Shift+k";
          next = "Down Control+j";
          prev = "Up Control+k";
        };
      };
    };
  };
}
