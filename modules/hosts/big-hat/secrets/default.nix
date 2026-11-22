{homePath, ...}: {
  age.secrets = {
    netrc = {
      file = ./github_token.age;
      path = "${homePath}/.netrc";
      owner = "gurami";
      group = "users";
      mode = "600";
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
