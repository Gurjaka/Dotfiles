{
  flake.nixosModules.programs = {
    programs = {
      nix-ld.enable = true;
      xfconf.enable = true;
      dconf.enable = true;
    };
  };
}
