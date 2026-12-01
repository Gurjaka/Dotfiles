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

  features = {
    core = [
      "boot"
      "console"
      "intel"
      "nix"
      "security"
      "services"
    ];

    cli = [
      "bash"
      "fish"
      "nvim"
      "tmux"
      "zoxide"
    ];
  };
in
  inputs.nixpkgs.lib.nixosSystem {
    specialArgs = hostSpec // {inherit duke inputs;};
    modules =
      [
        ./configuration.nix
        ./hardware-configuration.nix
        ./secrets/default.nix
        inputs.agenix.nixosModules.default
      ]
      ++ duke.featureModules features;
  }
