{
  flake.homeModules.jujutsu = {
    userGit,
    userEmail,
    ...
  }: {
    programs.jujutsu = {
      enable = true;
      settings = {
        user = {
          email = userEmail;
          name = userGit;
        };
      };
    };
  };
}
