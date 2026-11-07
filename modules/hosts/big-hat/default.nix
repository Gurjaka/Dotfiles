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
in
  inputs.nixpkgs.lib.nixosSystem {
    specialArgs = hostSpec // {inherit duke inputs;};
    modules =
      [
        # System
        ./configuration.nix
        ./secrets/default.nix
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
        "vm"
        "amd"
        "mime"
      ])
      ++ (duke.importFrom ../../feats/theme [
        "nati"
      ])
      ++ (duke.importFrom ../../feats/scripts [
        "default"
      ])
      # Cli
      ++ (duke.importFrom ../../feats/cli [
        "bash"
        "direnv"
        "fish"
        "git"
        "nh"
        "starship"
        "tmux"
        "zoxide"
        "mpd"
        "yazi"
      ])
      ++ (duke.importFrom ../../feats/cli/nvim [
        "default"
      ])
      # Desktop
      ++ (duke.importFrom ../../feats/desktop [
        "essentials"
        "gaming"
        "xserver"
        "librewolf"
      ])
      ++ (duke.importFrom ../../feats/desktop/qtile [
        "default"
      ]);
  }
