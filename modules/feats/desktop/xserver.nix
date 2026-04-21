{
  flake.nixosModules.xserver = {pkgs, ...}: {
    services.xserver = {
      enable = true;
      xkb.variant = "dvp";
      displayManager.startx.enable = true;
      excludePackages = [pkgs.xterm];
    };
  };
}
