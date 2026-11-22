{
  age.secrets = {
    forgejo = {
      file = ./forgejo.age;
      owner = "forgejo";
      group = "forgejo";
    };
    gemini_api = {
      file = ./gemini_api.age;
      group = "users";
      mode = "0440";
    };
    griggs_discord_token = {
      file = ./griggs_discord_token.age;
      group = "users";
      mode = "0440";
    };
    cert-pem = {
      file = ./cert-pem.age;
      group = "users";
      mode = "0440";
    };
    cloudflare-tunnel = {
      file = ./cloudflare-tunnel.age;
      group = "users";
      mode = "0440";
    };
    forgejo-runner = {
      file = ./forgejo-runner.age;
      mode = "0440";
    };
    codeberg-runner = {
      file = ./codeberg-runner.age;
      mode = "0440";
    };
    kavita-token = {
      file = ./kavita-token.age;
      mode = "0440";
    };
    devoc-env = {
      file = ./devoc-env.age;
      mode = "0440";
    };
    tg-token-rebase = {
      file = ./tg-token-rebase.age;
      group = "users";
      mode = "0440";
    };
    tg-chat-rebase = {
      file = ./tg-chat-rebase.age;
      group = "users";
      mode = "0440";
    };
  };
}
