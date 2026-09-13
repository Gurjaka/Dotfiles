{
  flake.homeModules.solaire = {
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
      ];
    };

    systemd.user.startServices = "sd-switch";

    news.display = "silent";
    nixpkgs.config.allowUnfree = true;

    programs.home-manager.enable = true;

    programs.btop.package = pkgs.btop-rocm;
  };
}
