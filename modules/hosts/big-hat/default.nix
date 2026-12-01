{
  inputs,
  duke,
}: let
  hostSpec = rec {
    hostname = "big-hat";
    username = "gurami";
    homePath = "/home/${username}";
    flakePath = "${homePath}/dotfiles";

    font = "JetBrainsMono Nerd Font";

    userEmail = "esartia.gurika@gmail.com";
    userGit = "Gurjaka";

    shell = "fish";
    colorscheme = "nord";
    junaAllThemes = import "${inputs.juna}/themes" {pkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";};
    wrapLib = inputs.nati.lib.wrappers;
  };

  features = {
    core = [
      "amd"
      "boot"
      "console"
      "documentation"
      "mime"
      "nix"
      "programs"
      "security"
      "services"
      "sound"
      "vm"
    ];

    cli = [
      "bash"
      "direnv"
      "fish"
      "git"
      "mpd"
      "nh"
      "nvim"
      "starship"
      "tmux"
      "yazi"
      "zoxide"
    ];

    desktop = [
      "essentials"
      "gaming"
      "qtile"
      "librewolf"
      "xserver"
    ];

    theme = ["nati"];
    scripts = ["default"];
  };
in
  inputs.nixpkgs.lib.nixosSystem {
    specialArgs = hostSpec // {inherit duke inputs;};
    modules =
      [
        # System
        ./configuration.nix
        ./hardware-configuration.nix
        ./secrets/default.nix
        inputs.nati.nixosModules.default
        inputs.agenix.nixosModules.default
      ]
      ++ duke.featureModules features;
  }
