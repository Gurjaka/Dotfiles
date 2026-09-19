{homePath, ...}: let
  mus = "${homePath}/music";
in {
  programs.nati.apps.mpdris = {
    enable = true;
    wrapper = pkgs: wrapLib:
      wrapLib.wrap {
        name = "mpDris2";
        pkg = pkgs.mpdris2;
        bin = "mpDris2";
        configFile = "mpDris2.conf";
        configText = ''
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
