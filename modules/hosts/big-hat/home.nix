{inputs, ...}: {
  flake.homeModules.big-hat = {
    pkgs,
    homePath,
    ...
  }: {
    home = {
      stateVersion = "26.05";
      username = "gurami";
      homeDirectory = homePath;
      sessionVariables = {
        EDITOR = "nvim";
        TERMINAL = "foot";
        PYTHONDONTWRITEBYTECODE = "1";
      };

      packages = with pkgs; [
        # File Management
        qbittorrent
        thunar
        unzip
        zip

        # Media Tools
        imv
        mpv
        wl-color-picker
        wl-clipboard
        pavucontrol

        alejandra

        # Communication
        telegram-desktop

        # Development Tools
        nix-output-monitor
        android-tools
        fzf
        gcc
        lazygit
        ripgrep
        zig
        inputs.kabra.packages.${pkgs.stdenv.hostPlatform.system}.kabra
        live-server

        # Media Tools
        eza
        mpc
        playerctl
        awww
      ];
    };

    systemd.user.startServices = "sd-switch";

    news.display = "silent";
    nixpkgs.config.allowUnfree = true;

    programs.home-manager.enable = true;

    programs.btop.package = pkgs.btop-rocm;
  };
}
