{pkgs, ...}: {
  imports = [
    ./bat.nix
    ./bash.nix
    ./btop.nix
    ./cava.nix
    ./direnv.nix
    ./focus-mode.nix
    ./fastfetch.nix
    ./fish.nix
    ./git.nix
    ./helix.nix
    ./mime.nix
    ./mpd.nix
    ./nh.nix
    ./nvim
    ./lf
    ./scripts
    ./starship.nix
    ./ruff.nix
    ./rmpc.nix
    ./tmux.nix
    ./tms.nix
    ./yazi.nix
    ./zoxide.nix
    ./zsh.nix
  ];

  home.packages = with pkgs; [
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
    cmatrix
    eza
    htop
    manga-cli
    mpc
    ncdu
    playerctl
    swww

    # File Management
    unzip
    zip
  ];
}
