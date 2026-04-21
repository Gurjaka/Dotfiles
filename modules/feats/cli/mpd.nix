{
  flake.homeModules.mpd = {
    pkgs,
    lib,
    config,
    homePath,
    ...
  }: let
    mus = "${homePath}/music";
  in {
    services = {
      mpd = {
        enable = true;
        musicDirectory = mus;
        network.listenAddress = "any";
        extraConfig = ''
          bind_to_address "localhost"
          audio_output {
          	type "pipewire"
          	name "My PipeWire Output"
          }
        '';
      };
    };

    home.packages = with pkgs; [mpdris2];
    xdg.configFile = lib.mkIf config.services.mpd.enable {
      "mpDris2/mpDris2.conf".text = ''
        [Connection]
        music_dir = ${mus}

        [Bling]
        notify = False
        notify_paused = True
        mmkeys = True
        cdprev = True

        [Notify]
        urgency = 0
        timeout = -1
        summary =
        body =
        paused_summary =
        paused_body =
      '';
    };
  };
}
