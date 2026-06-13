{
  flake.nixosModules.gaming = {pkgs, ...}: {
    programs = {
      steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        gamescopeSession.enable = false;
        extraCompatPackages = with pkgs; [proton-ge-bin];
        extraPackages = with pkgs; [
          protontricks
        ];
      };
      gamemode = {
        enable = true;
        enableRenice = true;
      };
      gamescope = {
        enable = false;
        capSysNice = false;
      };
    };
  };
}
