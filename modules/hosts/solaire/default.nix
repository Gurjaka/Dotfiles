{
  self,
  inputs,
  ...
}: {
  flake = let
    hostSpec = {
      hostname = "solaire";
      homePath = "/home/gurami/";
      flakePath = "/home/gurami/dotfiles";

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
        age
        boot
        console
        documentation
        nix
        programs
        security
        security
        services
        sound

        # Cli
        bash
        fish
        zsh

        # Desktop
        essentials
        qtile
        xserver
        intel
      ];
    };
    homeConfigurations.solaire = inputs.home-manager.lib.homeManagerConfiguration {
      extraSpecialArgs = hostSpec;
      pkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";
      modules = with self.homeModules; [
        # Cli
        solaire
        bash
        btop
        direnv
        fastfetch
        fish
        git
        jujutsu
        mpd
        nh
        nvim
        starship
        ruff
        rmpc
        tmux
        yazi
        zoxide
        zsh

        scripts

        # Desktop
        discord
        librewolf
        flameshot
        foot
        fuzzel
        parfait
        qtile
        swaync
        wlsunset
        zathura
        mangohud

        # Theme
        cursor
        gtk
        juna
        qt
      ];
    };
  };
}
