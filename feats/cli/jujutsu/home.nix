{
  userEmail,
  userGit,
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
}
