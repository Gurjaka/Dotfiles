{
  flake.homeModules.nvim = {pkgs, ...}: {
    xdg.configFile."nvim/lua".source = ./lua;

    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;

      initLua = builtins.readFile ./init.lua;

      plugins = with pkgs.vimPlugins; [
        # UI plugins
        mini-icons
        mini-notify
        mini-statusline
        mini-tabline
        nvim-web-devicons

        # LSP and completion
        cmp-nvim-lsp
        cmp-path
        cmp_luasnip
        friendly-snippets
        luasnip
        nvim-cmp
        nvim-lspconfig

        # Editing enhancements
        conform-nvim
        mini-clue
        mini-pairs
        mini-surround
        vim-illuminate
        vim-visual-multi

        # Notes and Markdown
        markdown-preview-nvim
        render-markdown-nvim
        todo-comments-nvim

        # Navigation and search
        telescope-nvim
        mini-files

        # NixOS specific
        nix-develop-nvim

        nvim-treesitter
        (nvim-treesitter.withPlugins (p:
          with p; [
            tree-sitter-bash
            tree-sitter-c
            tree-sitter-cpp
            tree-sitter-dockerfile
            tree-sitter-go
            tree-sitter-gomod
            tree-sitter-html
            tree-sitter-json
            tree-sitter-lua
            tree-sitter-markdown
            tree-sitter-markdown-inline
            tree-sitter-nix
            tree-sitter-php
            tree-sitter-python
            tree-sitter-todotxt
            tree-sitter-yaml
            tree-sitter-zig
          ]))
        nvim-treesitter-context
      ];

      extraPackages = with pkgs; [
        clang-tools
        gopls
        lua-language-server
        nixd
        pyright
        ruff
        stylua
        typescript-language-server
        vscode-langservers-extracted
        zls
      ];
    };
  };
}
