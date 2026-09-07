{
  flake.homeModules.foot = {font, ...}: {
    programs.foot = {
      enable = true;
      # Serivce doesn't work great, better to autostart with your compositor
      server.enable = false;
      settings = {
        main = {
          term = "foot";
          font = "${font}:size=12.5:style=Regular:antialias=true:autohint=false, monospace:size=14";
          font-bold = "${font}:size=12.5:style=Regular:antialias=true:autohint=false, monospace:size=14";
          font-italic = "${font}:size=12.5:style=Regular:antialias=true:autohint=false, monospace:size=14";
          font-bold-italic = "${font}:size=12.5:style=Regular:antialias=true:autohint=false, monospace:size=14";
          pad = "25x25";
          dpi-aware = "no";
        };
        mouse = {
          hide-when-typing = "yes";
        };
      };
    };
  };

  perSystem = {
    lib,
    pkgs,
    font,
    junaWrappers,
    myApps,
    ...
  }: let
    footConfig =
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
          font = "${font}:size=13, monospace:size14";
          pad = "25x25";
          dpi-aware = "no";
          shell = "${myApps.foot.themeInjector} ${pkgs.fish}/bin/fish";
        };
      };

    userConfigFile = pkgs.writeText "foot-user.ini" footConfig;

    spec =
      myApps.foot
      // {
        userConfigPath = "${userConfigFile}";
      };
  in {
    packages.foot = pkgs.symlinkJoin {
      name = "foot-juna";
      paths = [pkgs.foot];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/foot \
          --run '${junaWrappers.mkShim spec}' \
          ${lib.escapeShellArgs (junaWrappers.getFlags spec)} \
      '';
    };
  };
}
