{
  flake.
    nixosModules.git = {
    userGit ? "",
    userEmail ? "",
    ...
  }: {
    programs.git = {
      enable = true;
      lfs.enable = true;

      config = {
        user = {
          email = userEmail;
          name = userGit;
        };
        pull.rebase = true;
        push.autoSetupRemote = true;
        # Point core.excludesFile to the global gitignore file defined below
        core.excludesFile = "/etc/gitignore";
      };
    };

    environment.etc.gitignore.text = ''
      .envrc
      .direnv/
      __pycache__/
      result/
      result
      .cache/
      .ccls-cache/
      .clangd
      compile_commands.json
      xdg-shell-protocol.h
      .zig-cache
      zig-out/
    '';
  };
}
