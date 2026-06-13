{
  flake.nixosModules.age-big-hat = {homePath, ...}: {
    age.secrets = {
      netrc = {
        file = ./github_token.age;
        path = "${homePath}/.netrc";
        owner = "gurami";
        group = "users";
        mode = "600";
      };
    };
  };
}
