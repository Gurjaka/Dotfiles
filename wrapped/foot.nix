{
  lib,
  font,
  ...
}: let
  strip = color: builtins.substring 1 6 color;

  defaultFont = "${font}:size=12.5:style=Regular:antialias=true:autohint=false, monospace:size=14";
in rec {
  themed = true;
  configFile = "foot.ini";
  wrapper = pkgs: wrapLib:
    wrapLib.wrapThemed {
      name = "foot";
      pkg = pkgs.foot;
      bin = "foot";
      configFile = configFile;
    };
  templates = palette: {
    "${configFile}" =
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
          term = "foot";
          font = defaultFont;
          font-bold = defaultFont;
          font-italic = defaultFont;
          font-bold-italic = defaultFont;
          pad = "25x25";
          dpi-aware = "no";
        };

        mouse.hide-when-typing = "yes";

        colors-dark = {
          foreground = strip palette.base05;
          background = strip palette.base00;

          selection-foreground = strip palette.base04;
          selection-background = strip palette.base03;

          regular0 = strip palette.base02;
          regular1 = strip palette.base11;
          regular2 = strip palette.base14;
          regular3 = strip palette.base13;
          regular4 = strip palette.base09;
          regular5 = strip palette.base15;
          regular6 = strip palette.base08;
          regular7 = strip palette.base05;

          bright0 = strip palette.base03;
          bright1 = strip palette.base11;
          bright2 = strip palette.base14;
          bright3 = strip palette.base13;
          bright4 = strip palette.base09;
          bright5 = strip palette.base15;
          bright6 = strip palette.base07;
          bright7 = strip palette.base06;

          dim0 = strip palette.base00;
          dim1 = strip palette.base11;
          dim2 = strip palette.base14;
          dim3 = strip palette.base13;
          dim4 = strip palette.base09;
          dim5 = strip palette.base15;
          dim6 = strip palette.base08;
          dim7 = strip palette.base04;
        };
      };
  };
}
