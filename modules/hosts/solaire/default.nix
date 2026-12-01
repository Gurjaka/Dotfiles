{
  inputs,
  duke,
}: let
  hostSpec = rec {
    hostname = "solaire";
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
      "boot"
      "console"
      "documentation"
      "intel"
      "nix"
      "programs"
      "security"
      "services"
      "sound"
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
      "librewolf"
      "qtile"
      "xserver"
    ];

    scripts = ["default"];
    theme = ["nati"];
  };
in
  inputs.nixpkgs.lib.nixosSystem {
    specialArgs = hostSpec // {inherit duke inputs;};
    modules =
      [
        ./configuration.nix
        ./hardware-configuration.nix
        inputs.nati.nixosModules.default
        inputs.agenix.nixosModules.default
      ]
      ++ duke.featureModules features;
  }
