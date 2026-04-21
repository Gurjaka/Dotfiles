{
  flake.nixosModules.nix = {
    nix = {
      gc = {
        automatic = true;
        dates = "weekly";
      };
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        warn-dirty = false;
        auto-optimise-store = true;
      };
    };
  };
}
