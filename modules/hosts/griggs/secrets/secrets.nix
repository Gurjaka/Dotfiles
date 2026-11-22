let
  gurami = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDQv3Cpjg+r2Bkipu7Heu+qIhiMiSBFn10qpNJcST+iW";
  users = [gurami];

  system_desktop = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDwX8klQiy4FlpIN1E/Pifn58qZRjFISh8cAoVyjDV3M";
  system_server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB0vAvJeXcl032lgLhFMWFS5VJpvPQ6XtnTG807wxC6p";
  systems = [
    system_desktop
    system_server
  ];
in {
  "cert-pem.age".publicKeys = users ++ systems;
  "cloudflare-tunnel.age".publicKeys = users ++ systems;
  "forgejo-runner.age".publicKeys = users ++ systems;
  "immitch.age".publicKeys = users ++ systems;
  "navidrome.age".publicKeys = users ++ systems;
  "forgejo.age".publicKeys = users ++ systems;
  "filebrowser.age".publicKeys = users ++ systems;
  "gemini_api.age".publicKeys = users ++ systems;
  "griggs_discord_token.age".publicKeys = users ++ systems;
  "kavita-token.age".publicKeys = users ++ systems;
  "devoc-env.age".publicKeys = users ++ systems;
  "codeberg-runner.age".publicKeys = users ++ systems;
  "tg-token-rebase.age".publicKeys = users ++ systems;
  "tg-chat-rebase.age".publicKeys = users ++ systems;
}
