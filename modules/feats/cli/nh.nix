{
  flake.nixosModules.nh = {flakePath, ...}: {
    programs.nh = {
      enable = true;
      flake = flakePath;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep 3 --keep-since 3d";
      };
    };
  };
}
