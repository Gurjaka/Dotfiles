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
  };
}
