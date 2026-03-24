{
  inputs,
  pkgs,
  ...
}: let
  systemFeats = [
    "boot"
    "btrfs"
    "console"
    "documentation"
    "nix"
    "programs"
    "security"
    "services"
    "sound"
    "vm"
  ];

  cliFeats = [
    "bash"
    "fish"
    "zsh"
  ];

  desktopFeats = [
    "essentials"
    "gaming"
    "qtile"
    "xserver"
  ];
in {
  imports =
    [
      ./hardware-configuration.nix
      ../../feats/core/drivers/amd.nix
    ]
    ++ (map (feat: ../../feats/core/system/${feat}.nix) systemFeats)
    ++ (map (feat: ../../feats/cli/${feat}/default.nix) cliFeats)
    ++ (map (feat: ../../feats/desktop/${feat}/default.nix) desktopFeats);

  time.timeZone = "Asia/Tbilisi";
  i18n.defaultLocale = "en_US.UTF-8";

  networking = {
    hostName = "big-hat";
    networkmanager.enable = true;
  };

  users.users.gurami = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "audio"
      "pipewire"
      "gamemode"
    ];

    shell = pkgs.fish;
  };

  # move to laptop host
  # services = {
  #   thermald.enable = true;
  #
  #   auto-cpufreq = {
  #     enable = true;
  #     settings = {
  #       charger = {
  #         governor = "performance";
  #         turbo = "auto";
  #       };
  #
  #       battery = {
  #         governor = "powersave";
  #         turbo = "auto";
  #       };
  #     };
  #   };
  # };

  hardware = {
    bluetooth.enable = true;
    xpadneo.enable = true;
  };

  services.blueman.enable = true;

  nixpkgs.config.allowUnfree = true;

  environment = {
    sessionVariables = {
      WLR_NO_HARDWARE_CURSORS = 1;
      NIXOS_OZONE_WL = 1;
      MOZ_ENABLE_WAYLAND = 1;
      GDK_BACKEND = "wayland,x11";
      ELECTRON_OZONE_PLATFORM_HINT = "auto";
      SDL_VIDEODRIVER = "wayland,x11";
    };

    pathsToLink = ["/share/bash-completion"];

    systemPackages = with pkgs; [
      inputs.agenix.packages."${system}".default
      neovim
      git
      killall
      libnotify
      man-pages
      man-pages-posix
      nix-prefetch-git
      udiskie
    ];
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    noto-fonts-emoji-blob-bin
    liberation_ttf
    nerd-fonts.fira-code
    fira-code-symbols
    mplus-outline-fonts.githubRelease
    dina-font
    proggyfonts
    iosevka
    nerd-fonts.jetbrains-mono
    monaspace
    cascadia-code
  ];

  system.stateVersion = "26.05";
}
