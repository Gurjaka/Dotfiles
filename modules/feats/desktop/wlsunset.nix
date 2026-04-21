{
  flake.homeModules.wlsunset = {
    services.wlsunset = {
      enable = true;

      temperature = {
        day = 6000;
        night = 4500;
      };

      latitude = 41.680971;
      longitude = 44.028738;
    };
  };
}
