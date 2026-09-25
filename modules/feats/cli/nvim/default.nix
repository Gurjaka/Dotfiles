{inputs, ...}: {
  flake.nixosModules.nvim = {
    pkgs,
    lib,
    homePath,
    colorscheme,
    junaAllThemes,
    ...
  }: let
    themeSwitchT = ''
      _G.ThemeSwitcher = _G.ThemeSwitcher or {}

      local theme_table = {
        ${lib.concatStringsSep ",\n            "
        (lib.mapAttrsToList
          (name: theme: "[\"${name}\"] = { nvim_name = \"${theme.nvim.name or name}\" }")
          (lib.filterAttrs (n: v: v ? nvim) junaAllThemes))}
      }

      local theme_file = "${homePath}/.local/theme/.theme_name_nvim"
      vim.g.current_theme = vim.g.current_theme or "${colorscheme}"

      local function set_colorscheme(theme)
        local nvim_theme_name = theme
        if theme_table[theme] then
          nvim_theme_name = theme_table[theme].nvim_name
        end

        local ok, err = pcall(vim.cmd, "colorscheme " .. nvim_theme_name)
        if ok then
          vim.g.current_theme = theme
        end
      end

      function _G.ThemeSwitcher.reload(force)
        local f = io.open(theme_file, "r")
        if not f then return end
        local content = f:read("*l")
        f:close()
        if not content or content == "" then return end

        local new_theme = content:gsub("^%s*(.-)%s*$", "%1")
        if new_theme ~= "" and (new_theme ~= vim.g.current_theme or force) then
          local nvim_name = theme_table[new_theme] and theme_table[new_theme].nvim_name or new_theme

          local ok, err = pcall(vim.cmd, "colorscheme " .. nvim_name)
          if ok then
            vim.g.current_theme = new_theme
          else
            vim.notify("ThemeSwitcher: Failed to set " .. nvim_name .. ": " .. err, vim.log.levels.ERROR)
          end
        end
      end

      if _G.ThemeSwitcher.fs_event then
        _G.ThemeSwitcher.fs_event:stop()
        _G.ThemeSwitcher.fs_event:close()
        _G.ThemeSwitcher.fs_event = nil
      end

      local uv = vim.uv or vim.loop
      _G.ThemeSwitcher.fs_event = uv.new_fs_event()

      local function start_watcher()
        if not _G.ThemeSwitcher.fs_event then return end

        _G.ThemeSwitcher.fs_event:start(theme_file, { watch_entry = true }, function(err, filename, events)
          if err then return end

          -- Handle atomic writes/renames where the inode changes:
          -- Re-start watcher to follow the new file path if renamed/unlinked
          if events and (events.rename or events.change) then
            _G.ThemeSwitcher.fs_event:stop()
            vim.defer_fn(function()
              start_watcher()
            end, 20)
          end

          vim.schedule(function()
            _G.ThemeSwitcher.reload()
          end)
        end)
      end

      start_watcher()

      _G.ThemeSwitcher.reload()

      vim.api.nvim_create_user_command("ReloadTheme", function() _G.ThemeSwitcher.reload(true) end, {})
    '';

    themeSettings = let
      currentTheme = junaAllThemes."${colorscheme}";
    in ''
      ${lib.concatStringsSep "\n" (map (theme: theme.nvim.settings) (builtins.attrValues junaAllThemes))}
      colorscheme ${currentTheme.nvim.name}

      highlight Normal guibg=${currentTheme.colors.base00}
      highlight NormalFloat guibg=${currentTheme.colors.base01}
      highlight SignColumn guibg=${currentTheme.colors.base00}

      ReloadTheme
    '';

    themePlugins = map (theme: theme.nvim.package) (builtins.attrValues junaAllThemes);
  in {
    imports = [inputs.mnw.nixosModules.mnw];

    programs.mnw = {
      enable = true;
      aliases = ["vi" "vim"];
      # defaultEditor = true;

      initLua = themeSwitchT + (builtins.readFile ./init.lua);
      initViml = themeSettings;

      plugins.startAttrs.myconfig = ./.;

      plugins.start = with pkgs.vimPlugins;
        [
          mini-icons
          mini-notify
          mini-statusline
          mini-tabline
          nvim-web-devicons
          cmp-nvim-lsp
          cmp-path
          cmp_luasnip
          friendly-snippets
          luasnip
          nvim-cmp
          nvim-lspconfig
          conform-nvim
          mini-clue
          mini-pairs
          mini-surround
          vim-illuminate
          vim-visual-multi
          markdown-preview-nvim
          render-markdown-nvim
          todo-comments-nvim
          telescope-nvim
          mini-files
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
        ]
        ++ themePlugins;

      extraBinPath = with pkgs; [
        clang-tools
        gopls
        lua-language-server
        nixd
        marksman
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
