{
  pkgs,
  lib,
  junaWrappers,
  myApps,
}:
pkgs.symlinkJoin {
  name = "helix-juna";
  paths = [pkgs.helix];
  buildInputs = [pkgs.makeWrapper];
  postBuild = ''
    wrapProgram $out/bin/hx \
      --run '${junaWrappers.mkShim myApps.helix}' \
      ${lib.escapeShellArgs (junaWrappers.getFlags myApps.helix)} \
  '';
}
