{
  userEmail,
  userName,
  ...
}: {
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user = {
        email = userEmail;
        name = userName;
      };
    };
    ignores = [
      ".envrc"
      ".direnv/"
      "__pycache__/"
      "result/"
      "result"
      ".cache/"
      ".ccls-cache/"
      ".clangd"
      "compile_commands.json"
      "xdg-shell-protocol.h"
    ];
  };
}
