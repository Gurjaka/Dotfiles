{
  pkgs,
  lib,
  junaWrappers,
  myApps,
}: let
  userConfigFile = pkgs.writeText "btop.conf" ''
    color_theme = "btop-juna"
  '';
in
  pkgs.symlinkJoin {
    name = "btop-juna";
    paths = [pkgs.btop];
    buildInputs = [pkgs.makeWrapper];
    postBuild = ''
      wrapProgram $out/bin/btop \
        --run '${junaWrappers.mkShim myApps.btop}' \
        ${lib.escapeShellArgs (junaWrappers.getFlags myApps.btop)} \
        --add-flags "--config ${userConfigFile}"
    '';
  }
