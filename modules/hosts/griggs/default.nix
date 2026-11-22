{
  inputs,
  duke,
}: let
  hostSpec = rec {
    hostname = "griggs";
    username = "gurami";
    userEmail = "esartia.gurika@gmail.com";
    userGit = "Gurjaka";
    junaAllThemes = import "${inputs.juna}/themes" {pkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";};
    homePath = "/home/${username}";
    flakePath = "${homePath}/dotfiles";
    font = "JetBrainsMono Nerd Font";
    colorscheme = "nord";
    wrapLib = inputs.nati.lib.wrappers;
  };
in
  inputs.nixpkgs.lib.nixosSystem {
    specialArgs = hostSpec // {inherit duke inputs;};
    modules =
      [
        # System
        ./configuration.nix
        ./secrets/default.nix
      ]
      ++ (duke.importFrom ../../feats/core [
        "boot"
        "console"
        "nix"
        "security"
        "services"
        "intel"
      ])
      # Cli
      ++ (duke.importFrom ../../feats/cli [
        "fish"
        "bash"
        "tmux"
        "zoxide"
      ])
      ++ (duke.importFrom ../../feats/cli/nvim [
        "default"
      ]);
  }
