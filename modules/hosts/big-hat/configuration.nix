{
  inputs,
  pkgs,
  lib,
  config,
  username,
  duke,
  ...
}: {
  imports =
    [
      ./hardware-configuration.nix
      inputs.agenix.nixosModules.default
    ]
    ++ (duke.importFrom ../../../wrapped [
      "foot"
      "btop"
      "fastfetch"
      "foot"
      "fuzzel"
      "rmpc"
      "qtile"
      "swaync"
      "vesktop"
      "mpdris"
      "ruff"
      "librewolf"
      "mangohud"
    ]);

  boot.kernelPackages = lib.mkForce (
    pkgs.linuxPackagesFor
    inputs.cachyos-kernel.packages.x86_64-linux.linux-cachyos-bore-lto-zen4
  );

  boot.extraModprobeConfig = ''
    options amdgpu ppfeaturemask=0xffffffff
  '';

  nix.settings = {
  };

  time.timeZone = "Asia/Tbilisi";
  i18n.defaultLocale = "en_US.UTF-8";

  networking = {
    hostName = "big-hat";
    enableIPv6 = false;
    nameservers = ["1.1.1.1" "1.0.0.1"];
    networkmanager = {
      enable = true;
      insertNameservers = config.networking.nameservers;
    };
  };

  hardware = {
    bluetooth.enable = true;
    xpadneo.enable = true;
  };

  services = {
    blueman.enable = true;
    tailscale.enable = true;
    lact = {
      enable = true;
      settings = {
        version = 7;
        daemon = {
          log_level = "info";
          admin_group = "wheel";
          disable_clocks_cleanup = false;
        };
        apply_settings_timer = 5;
        gpus."1002:747E-1458:2413-0000:03:00.0" = {
          fan_control_enabled = false;
          pmfw_options.zero_rpm = true;
          power_cap = 280.0;
          performance_level = "manual";
          max_memory_clock = 1250;
          voltage_offset = -50;
          power_profile_mode_index = 0;
        };
        current_profile = null;
        auto_switch_profiles = false;
      };
    };
  };

  nixpkgs.config.allowUnfree = true;

  environment = {
    sessionVariables = {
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

  # nati.wantedApps = [
  #   "btop"
  #   "fastfetch"
  #   "foot"
  #   "fuzzel"
  #   "rmpc"
  #   "qtile"
  #   "swaync"
  #   "vesktop"
  #   "mpdris"
  #   "ruff"
  #   "librewolf"
  #   "mangohud"
  # ];

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "audio"
      "pipewire"
      "gamemode"
    ];

    shell = pkgs.fish;

    packages = with pkgs; [
      # File Management
      qbittorrent
      thunar
      unzip
      zip

      # Media Tools
      (flameshot.override {enableWlrSupport = true;})
      imv
      mpv
      pavucontrol
      wl-clipboard
      wl-color-picker

      # Communication
      telegram-desktop

      # Development Tools
      alejandra
      android-tools
      fzf
      gcc
      inputs.kabra.packages.${pkgs.stdenv.hostPlatform.system}.kabra
      lazygit
      live-server
      nix-output-monitor
      ripgrep
      zig

      # Media Tools
      awww
      eza
      mpc
      playerctl
    ];
  };

  fonts.packages = with pkgs; [
    noto-fonts-color-emoji
    noto-fonts-emoji-blob-bin
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    monaspace
    maple-mono.NF
  ];

  system.stateVersion = "26.05";
}
