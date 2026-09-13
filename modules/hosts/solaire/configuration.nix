{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.solaire = {
    pkgs,
    username,
    ...
  }: {
    imports = [
      self.nixosModules.solaire-hardware
      inputs.agenix.nixosModules.default
    ];

    time.timeZone = "Asia/Tbilisi";
    i18n.defaultLocale = "en_US.UTF-8";

    networking = {
      hostName = "solaire";
      networkmanager.enable = true;
    };

    services = {
      thermald.enable = true;

      auto-cpufreq = {
        enable = true;
        settings = {
          charger = {
            governor = "performance";
            turbo = "auto";
          };

          battery = {
            governor = "powersave";
            turbo = "auto";
          };
        };
      };
    };

    hardware = {
      bluetooth.enable = true;
      xpadneo.enable = true;
    };

    services.blueman.enable = true;

    nixpkgs.config.allowUnfree = true;

    nati.wantedApps = [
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
    ];

    users.users.${username} = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
        "audio"
        "pipewire"
      ];

      shell = pkgs.fish;

      packages = with pkgs; [
        # File Management
        localsend
        thunar
        unzip
        zip

        # Media Tools
        (flameshot.override {enableWlrSupport = true;})
        imv
        mpv
        wl-color-picker

        # Productivity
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
        lazygit
        ripgrep
        yt-dlp

        # Media Tools
        ani-cli
        brightnessctl
        eza
        manga-cli
        mpc
        playerctl
        awww
      ];
    };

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

    fonts.packages = with pkgs; [
      noto-fonts-color-emoji
      noto-fonts-emoji-blob-bin
      nerd-fonts.fira-code
      nerd-fonts.jetbrains-mono
      monaspace
    ];

    system.stateVersion = "26.05";
  };
}
