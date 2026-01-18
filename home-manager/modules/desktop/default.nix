{pkgs, ...}: {
  imports = [
    ./alacritty.nix
    ./brave.nix
    ./cursor.nix
    ./discord
    ./firefox
    ./flameshot.nix
    ./foot.nix
    ./fuzzel.nix
    ./ghostty.nix
    ./kitty.nix
    ./librewolf.nix
    ./mangohud.nix
    ./obs.nix
    ./pretty.nix
    ./qtile
    ./rofi.nix
    ./sway.nix
    ./swaync.nix
    ./vivaldi
    ./wlsunset.nix
    ./zathura.nix
  ];

  home.packages = with pkgs; [
    # File Management
    eog
    localsend
    qbittorrent
    thunar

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
  ];
}
