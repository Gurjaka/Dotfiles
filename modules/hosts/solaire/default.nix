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
in
  inputs.nixpkgs.lib.nixosSystem {
    specialArgs = hostSpec // {inherit duke inputs;};
    modules =
      [
        # System
        ./configuration.nix
        inputs.nati.nixosModules.default
      ]
      ++ (duke.importFrom ../../feats/core [
        "boot"
        "console"
        "documentation"
        "nix"
        "programs"
        "security"
        "services"
        "sound"
        "intel"
      ])
      ++ (duke.importFrom ../../feats/theme [
        "nati"
      ])
      # Cli
      ++ (duke.importFrom ../../feats/cli [
        "fish"
        "bash"
        "direnv"
        "git"
        "mpd"
        "nh"
        "starship"
        "tmux"
        "yazi"
        "zoxide"
      ])
      ++ (duke.importFrom ../../feats/cli/nvim [
        "default"
      ])
      ++ (duke.importFrom ../../feats/scripts [
        "default"
      ])
      # Desktop
      ++ (duke.importFrom ../../feats/desktop [
        "essentials"
        "xserver"
        "librewolf"
      ])
      ++ (duke.importFrom ../../feats/desktop/qtile [
        "default"
      ]);
  }
