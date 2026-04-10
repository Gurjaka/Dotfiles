let
  gurami = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDQv3Cpjg+r2Bkipu7Heu+qIhiMiSBFn10qpNJcST+iW";
  users = [gurami];

  system_desktop = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDwX8klQiy4FlpIN1E/Pifn58qZRjFISh8cAoVyjDV3M";
  system_server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPAqwJVdgYPYr9Rfc8BoNmH9gQa1+T5qBc3hUrfF+7b7";
  systems = [
    system_desktop
    system_server
  ];
in {
  "immitch.age".publicKeys = users ++ systems;
  "navidrome.age".publicKeys = users ++ systems;
  "forgejo.age".publicKeys = users ++ systems;
  "filebrowser.age".publicKeys = users ++ systems;
  "asklaw.age".publicKeys = users ++ systems;
}
