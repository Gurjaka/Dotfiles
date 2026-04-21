{
  flake.nixosModules.security = {
    security = {
      polkit.enable = true;
      rtkit.enable = true;
    };
  };
}
