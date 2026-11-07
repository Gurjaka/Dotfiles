{
  self,
  inputs,
  ...
}: {
  flake = let
    hostSpec = rec {
      hostname = "griggs";
      username = "gurami";
      userEmail = "esartia.gurika@gmail.com";
      userGit = "Gurjaka";
      junaAllThemes = import "${inputs.juna}/themes" {pkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";};
      homePath = "/home/${username}";
      flakePath = "${homePath}/dotfiles";
      font = "JetBrainsMono Nerd Font";
      colorscheme = self.colorscheme;
      wrapLib = inputs.nati.lib.wrappers;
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
