{
  self,
  inputs,
  ...
}: {
  flake = let
    hostSpec = {
      hostname = "griggs";
      userEmail = "esartia.gurika@gmail.com";
      userGit = "Gurjaka";
    };
  in {
    nixosConfigurations.griggs = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = hostSpec;
      modules = with self.nixosModules; [
        # System
        griggs
        age-griggs
        boot
        console
        nix
        security
        services
        intel

        # Cli
        bash
        tmux
        nvim
      ];
    };
  };
}
