{
  self,
  inputs,
  ...
}: {
  flake = let
    hostSpec = {
      hostname = "big-hat";
      homePath = "/home/gurami";
      flakePath = "/home/gurami/dotfiles";

      font = "JetBrainsMono Nerd Font";

      userEmail = "esartia.gurika@gmail.com";
      userGit = "Gurjaka";

      shell = "fish";
    };
  in {
    nixosConfigurations.big-hat = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = hostSpec;
      modules = with self.nixosModules; [
        # System
        big-hat
        age-big-hat
        boot
        btrfs
        console
        documentation
        nix
        programs
        security
        security
        services
        sound
        vm

        # Cli
        bash
        fish
        zsh

        # Desktop
        essentials
        gaming
        qtile
        xserver
        amd
      ];
    };
    homeConfigurations.big-hat = inputs.home-manager.lib.homeManagerConfiguration {
      extraSpecialArgs = hostSpec;
      pkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";
      modules = with self.homeModules; [
        # Cli
        big-hat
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
