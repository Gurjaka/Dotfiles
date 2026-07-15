{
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
        gemini-cli
        lazygit
        ripgrep
        zig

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
