{
  flake.nixosModules.documentation = {
    documentation = {
      enable = true;
      man.enable = true;
      dev.enable = true;
    };
  };
}
