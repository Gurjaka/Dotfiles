{
  flake.nixosModules.direnv = {
    programs.direnv = {
      enable = true;
      silent = true;
      nix-direnv.enable = true;
      angrr.enable = true;
    };
  };
}
