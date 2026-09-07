{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.big-hat = {
    lib,
    config,
    pkgs,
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

    fonts.packages = with pkgs; [
      noto-fonts-color-emoji
      noto-fonts-emoji-blob-bin
      nerd-fonts.fira-code
      nerd-fonts.jetbrains-mono
      monaspace
      maple-mono.NF
    ];

    system.stateVersion = "26.05";
  };
}
