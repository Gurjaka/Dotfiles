{
  self,
  inputs,
  ...
}: {
  flake = let
    hostSpec = rec {
      hostname = "big-hat";
      username = "gurami";
      homePath = "/home/${username}";
      flakePath = "${homePath}/dotfiles";

      font = "JetBrainsMono Nerd Font";

      userEmail = "esartia.gurika@gmail.com";
      userGit = "Gurjaka";

      shell = "fish";
      colorscheme = self.colorscheme;
      junaAllThemes = import "${inputs.juna}/themes" {pkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";};
      wrapLib = inputs.nati.lib.wrappers;
    };
  in {
    nixosConfigurations.big-hat = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = hostSpec;
      modules = with self.nixosModules; [
        # System
        big-hat
        age-big-hat
        boot
        console
        documentation
        nix
        programs
        security
        services
        sound
        vm
        nati-custom
        scripts

        # Cli
        bash
        direnv
        fish
        git
        nh
        starship
        tmux
        zoxide
        mpd
        nvim
        yazi

        # Desktop
        essentials
        gaming
        qtile
        xserver
        amd
        librewolf
        mime

        inputs.nati.nixosModules.default
      ];
    };
  };
}
