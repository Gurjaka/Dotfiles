{
  flake.nixosModules.mpd = {
    username,
    homePath,
    ...
  }: let
    mus = "${homePath}/music";
  in {
    services.mpd = {
      enable = true;
      user = username;
      startWhenNeeded = true;
      settings = {
        music_directory = mus;
        bind_to_address = "localhost";
        audio_output = [
          {
            type = "pipewire";
            name = "My PipeWire Output";
          }
        ];
      };
    };

    systemd.services.mpd = {
      wantedBy = ["graphical-session.target"];
      after = ["graphical-session-pre.target"];
      environment.XDG_RUNTIME_DIR = "/run/user/1000";
    };
  };
}
