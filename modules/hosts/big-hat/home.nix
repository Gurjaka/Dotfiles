{inputs, ...}: {
  flake.homeModules.big-hat = {pkgs, ...}: {
    imports = [inputs.juna.homeManagerModules.default];

    home = {
      stateVersion = "26.05";
      username = "gurami";
      homeDirectory = "/home/gurami/";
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
        manga-cli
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
