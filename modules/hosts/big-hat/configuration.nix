{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.big-hat = {
    lib,
    config,
    pkgs,
    username,
    colorscheme,
    ...
  }: {
    imports = [
      self.nixosModules.big-hat-hardware
      inputs.agenix.nixosModules.default
    ];

    boot.kernelPackages = lib.mkForce (
      pkgs.linuxPackagesFor
      inputs.cachyos-kernel.packages.x86_64-linux.linux-cachyos-bore-lto-zen4
    );

    nix.settings = {
      substituters = ["https://attic.xuyh0120.win/lantian"];
      trusted-public-keys = ["lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="];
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

        inputs.nati.packages.${pkgs.stdenv.hostPlatform.system}.default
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

    systemd.user.services.nati-boot = {
      description = "Apply nati theme configuration on session startup";
      wantedBy = ["graphical-session.target"];
      after = ["graphical-session-pre.target"];

      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = "${inputs.nati.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/nati switch ${colorscheme}";
      };
    };

    system.stateVersion = "26.05";
  };
}
