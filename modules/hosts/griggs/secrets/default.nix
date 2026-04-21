{
  flake.nixosModules.age-griggs = {
    age.secrets = {
      forgejo = {
        file = ./forgejo.age;
        owner = "forgejo";
        group = "forgejo";
      };
      filebrowser = {
        file = ./filebrowser.age;
        owner = "filebrowser";
        group = "filebrowser";
      };
    };
  };
}
