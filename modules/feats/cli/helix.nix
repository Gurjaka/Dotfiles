{
  flake.homeModules.helix = {pkgs, ...}: {
    programs.helix = {
      enable = true;
      settings = {
        editor = {
          line-number = "relative";
          scrolloff = 8;
          cursorline = true;
          idle-timeout = 250;
          cursor-shape = {
            insert = "bar";
            normal = "block";
            select = "underline";
          };
          indent-guides = {
            render = true;
            character = "▏";
          };
          search = {
            smart-case = true;
            wrap-around = true;
          };
          bufferline = "always";
          color-modes = true;
          soft-wrap.enable = false;
          auto-save = false;
        };
      };
      languages = {
        language-server = {
          clangd = {
            command = "clangd";
            args = [
              "--background-index"
              "--clang-tidy"
              "--completion-style=detailed"
              "--header-insertion=iwyu"
              "--offset-encoding=utf-16"
              "--pch-storage=memory"
              "--all-scopes-completion"
              "--function-arg-placeholders"
              "--header-insertion-decorators"
              "--log=error"
            ];
          };
          gopls = {command = "gopls";};
          pyright = {command = "pyright";};
          nixd = {
            command = "nixd";
            config = {
              nixd = {
                formatting = {command = "alejandra";};
                nixpkgs = {expr = "import <nixpkgs> { }";};
              };
            };
          };
          "lua-language-server" = {
            command = "lua-language-server";
            config = {
              Lua = {
                runtime = {
                  version = "LuaJIT";
                };
                diagnostics = {
                  globals = [
                    "vim"
                    "require"
                  ];
                };
                workspace = {
                  library = [];
                };
                telemetry = {
                  enable = false;
                };
              };
            };
          };
          "typescript-language-server" = {command = "typescript-language-server";};
          zls = {command = "zls";};
          "html-language-server" = {command = "html-language-server";};
        };
        language = [
          {
            name = "c";
            language-servers = ["clangd"];
            formatter = {command = "clang-format";};
            indent = {
              tab-width = 2;
              unit = "  ";
            };
          }
          {
            name = "cpp";
            language-servers = ["clangd"];
            formatter = {command = "clang-format";};
            indent = {
              tab-width = 2;
              unit = "  ";
            };
          }
          {
            name = "go";
            language-servers = ["gopls"];
            formatter = {command = "goimports";};
          }
          {
            name = "python";
            language-servers = ["pyright"];
            formatter = {
              command = "ruff";
              args = ["format" "-"];
            };
            auto-format = true;
          }
          {
            name = "nix";
            language-servers = ["nixd"];
            formatter = {command = "alejandra";};
            auto-format = true;
            indent = {
              tab-width = 2;
              unit = "  ";
            };
          }
          {
            name = "lua";
            language-servers = ["lua-language-server"];
            formatter = {command = "stylua";};
            auto-format = true;
          }
          {
            name = "typescript";
            language-servers = ["typescript-language-server"];
          }
          {
            name = "javascript";
            language-servers = ["typescript-language-server"];
          }
          {
            name = "zig";
            language-servers = ["zls"];
            formatter = {
              command = "zig";
              args = ["fmt"];
            };
            auto-format = true;
          }
          {
            name = "html";
            language-servers = ["html-language-server"];
          }
        ];
      };
      extraPackages = with pkgs; [
        clang-tools
        gopls
        lua-language-server
        nixd
        pyright
        ruff
        typescript-language-server
        vscode-langservers-extracted
        zls
        # Formatters
        alejandra
        stylua
      ];
    };
  };

  perSystem = {
    pkgs,
    lib,
    junaWrappers,
    myApps,
    ...
  }: {
    packages.helix = pkgs.symlinkJoin {
      name = "helix-juna";
      paths = [pkgs.helix];
      buildInputs = [pkgs.makeWrapper];
      postBuild = ''
        wrapProgram $out/bin/hx \
          --run '${junaWrappers.mkShim myApps.helix}' \
          ${lib.escapeShellArgs (junaWrappers.getFlags myApps.helix)} \
      '';
    };
  };
}
