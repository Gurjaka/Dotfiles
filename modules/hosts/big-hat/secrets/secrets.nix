let
  gurami = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDQv3Cpjg+r2Bkipu7Heu+qIhiMiSBFn10qpNJcST+iW";
  users = [gurami];

  system_desktop = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAII2H1ydttOWwMwCaGvUewtdQEuvi29tpJh2/g1BA59AU root@big-hat";
  systems = [system_desktop];
in {
  "github_token.age".publicKeys = users ++ systems;
  "github_recovery_codes.age".publicKeys = users ++ systems;
  "matrix_keys.age".publicKeys = users ++ systems;
  "ente_keys.age".publicKeys = users ++ systems;
  "discord_token.age".publicKeys = users ++ systems;
  "qdrant_info.age".publicKeys = users ++ systems;
  "bt-master.age".publicKeys = users ++ systems;
  "bt-vault.age".publicKeys = users ++ systems;
  "tg-token-rebase.age".publicKeys = users ++ systems;
  "tg-chat-rebase.age".publicKeys = users ++ systems;
}
