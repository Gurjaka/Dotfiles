{
  self,
  inputs,
  ...
}: {
  flake = let
    hostSpec = rec {
      hostname = "solaire";
      homePath = "/home/gurami";
      flakePath = "${homePath}/dotfiles";

      font = "JetBrainsMono Nerd Font";

      userEmail = "esartia.gurika@gmail.com";
      userGit = "Gurjaka";

      shell = "fish";
      colorscheme = self.colorscheme;
    };
  in {
    nixosConfigurations.solaire = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = hostSpec;
      modules = with self.nixosModules; [
        # System
        solaire
        boot
        console
        documentation
        nix
        programs
        security
        services
        sound
        intel
        nati

        # Cli
        fish
        bash
        direnv
        fish
        git
        mpd
        nh
        nvim
        starship
        tmux
        yazi
        zoxide
        scripts

        # Desktop
        essentials
        qtile
        xserver
        qtile
        qt
      ];
    };
  };
}
