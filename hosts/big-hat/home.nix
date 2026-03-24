{
  pkgs,
  homePath,
  ...
}: let
  cliFeats = [
    "bash"
    "btop"
    "direnv"
    "fastfetch"
    "fish"
    "git"
    "helix"
    "jujutsu"
    "mpd"
    "nh"
    "nvim"
    "scripts"
    "starship"
    "ruff"
    "rmpc"
    "tmux"
    "yazi"
    "zoxide"
    "zsh"
  ];

  desktopFeats = [
    "discord"
    "librewolf"
    "flameshot"
    "foot"
    "fuzzel"
    "mangohud"
    "parfait"
    "qtile"
    "swaync"
    "wlsunset"
    "zathura"
  ];

  themeFeats = [
    "cursor"
    "gtk"
    "juna"
    "qt"
  ];
in {
  imports =
    [../../feats/core/mime/home.nix]
    ++ (map (feat: ../../feats/cli/${feat}/home.nix) cliFeats)
    ++ (map (feat: ../../feats/desktop/${feat}/home.nix) desktopFeats)
    ++ (map (feat: ../../feats/theme/${feat}/home.nix) themeFeats);

  home = {
    stateVersion = "26.05";
    username = "gurami";
    homeDirectory = homePath;
    sessionVariables = {
      EDITOR = "nvim";
      TERMINAL = "foot";
    };

    packages = with pkgs; [
      # File Management
      localsend
      qbittorrent
      thunar
      unzip
      zip

      # Media Tools
      imv
      mpv
      wl-color-picker

      # Productivity
      libreoffice
      pavucontrol

      # Networking
      networkmanagerapplet
      wl-clipboard

      # Communication
      telegram-desktop

      # Development Tools
      nix-output-monitor
      alejandra
      android-tools
      fzf
      gcc
      gemini-cli
      lazygit
      ripgrep
      yt-dlp

      # Media Tools
      ani-cli
      brightnessctl
      eza
      htop
      manga-cli
      mpc
      ncdu
      playerctl
      swww
    ];
  };

  systemd.user.startServices = "sd-switch";

  news.display = "silent";
  nixpkgs.config.allowUnfree = true;

  programs.home-manager.enable = true;

  programs.btop.package = pkgs.btop-rocm;
}
