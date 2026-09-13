{
  pkgs,
  lib,
}: {
  wrap = {
    name,
    pkg,
    bin,
    configFlag ? "--config",
    configFile,
    configText,
  }:
    pkgs.symlinkJoin {
      inherit name;
      paths = [pkg];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/${bin} \
          --add-flags "${configFlag} ${pkgs.writeText configFile configText}"
      '';
    };

  wrapFlags = {
    name,
    pkg,
    bin,
    flags,
  }:
    pkgs.symlinkJoin {
      inherit name;
      paths = [pkg];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/${bin} \
          --add-flags "${flags}"
      '';
    };

  wrapEnv = {
    name,
    pkg,
    bin,
    envVars,
  }:
    pkgs.symlinkJoin {
      inherit name;
      paths = [pkg];
      buildInputs = [pkgs.makeWrapper];
      postBuild = lib.concatStringsSep "\n" (
        lib.mapAttrsToList (var: val: ''
          wrapProgram $out/bin/${bin} --set ${var} "${val}"
        '')
        envVars
      );
    };

  wrapThemed = {
    name,
    pkg,
    bin,
    configFlag ? "--config",
    configFile,
    extraFlags ? "",
  }:
    pkgs.symlinkJoin {
      inherit name;
      paths = [pkg];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/${bin} \
          --add-flags "${extraFlags} ${configFlag} \$XDG_RUNTIME_DIR/nati/${configFile}" \
      '';
    };
}
