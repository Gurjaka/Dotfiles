{
  lib,
  font,
  ...
}: {
  programs.nati.apps.fuzzel = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrapThemed {
        name = "fuzzel";
        pkg = pkgs.fuzzel;
        bin = "fuzzel";
        configFile = "fuzzel.ini";
      };
    templates = palette: {
      "fuzzel.ini".content =
        lib.generators.toINI {
          mkKeyValue = lib.generators.mkKeyValueDefault {
            mkValueString = v:
              if v == true
              then "yes"
              else if v == false
              then "no"
              else if lib.isString v
              then v
              else lib.generators.mkValueStringDefault {} v;
          } "=";
        } {
          main = {
            terminal = "foot";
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
          colors = {
            background = "${palette.base00}FF";
            text = "${palette.base05}FF";
            selection = "${palette.base09}FF";
            selection-text = "${palette.base01}FF";
            border = "${palette.base10}FF";
            match = "${palette.base11}FF";
            selection-match = "${palette.base01}FF";
            prompt = "${palette.base08}FF";
          };
        };
    };
  };
}
