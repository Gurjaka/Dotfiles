{
  inputs,
  pkgs,
  lib,
  colorscheme,
  junaAllThemes,
  ...
}: let
  # Filter themes with nvim package and warn about missing ones
  themeWarnings = lib.concatLists (
    lib.mapAttrsToList (
      name: theme:
        lib.optional (!(theme ? nvim && theme.nvim ? package))
        "Theme '${name}' is missing an nvim configuration/package; Neovim integration skipped for this theme."
    )
    junaAllThemes
  );

  warnAll = x: builtins.foldl' (acc: msg: lib.warn msg acc) x themeWarnings;

  nvimThemes = lib.filterAttrs (n: v: v ? nvim && v.nvim ? package) junaAllThemes;

  themeSwitchT = ''
    _G.ThemeSwitcher = _G.ThemeSwitcher or {}

    local theme_table = {
      ${lib.concatStringsSep ",\n            "
      (lib.mapAttrsToList
        (name: theme: "[\"${name}\"] = { nvim_name = \"${theme.nvim.name or name}\", base00 = \"${theme.colors.base00}\", base01 = \"${theme.colors.base01}\" }")
        nvimThemes)}
    }

    local runtime_dir = vim.env.XDG_RUNTIME_DIR or ("/run/user/" .. tostring(vim.fn.getuid()))
    local state_dir = runtime_dir .. "/nati-state"
    local theme_file = state_dir .. "/.theme_name_nvim"
    vim.g.current_theme = vim.g.current_theme or "${colorscheme}"

    function _G.ThemeSwitcher.reload(force)
      local f = io.open(theme_file, "r")
      if not f then return end
      local content = f:read("*l")
      f:close()
      if not content or content == "" then
        if not force then
          vim.defer_fn(function() _G.ThemeSwitcher.reload(true) end, 50)
        end
        return
      end

      local new_theme = content:gsub("^%s*(.-)%s*$", "%1")
      if new_theme ~= "" and (new_theme ~= vim.g.current_theme or force) then
        local entry = theme_table[new_theme]
        local nvim_name = entry and entry.nvim_name or new_theme

        local ok, err = pcall(vim.cmd, "colorscheme " .. nvim_name)
        if ok then
          vim.g.current_theme = new_theme
          if entry and entry.base00 and entry.base01 then
            pcall(vim.api.nvim_set_hl, 0, "Normal", { bg = entry.base00 })
            pcall(vim.api.nvim_set_hl, 0, "NormalFloat", { bg = entry.base01 })
            pcall(vim.api.nvim_set_hl, 0, "SignColumn", { bg = entry.base00 })
          end
        else
          vim.notify("ThemeSwitcher: Failed to set " .. nvim_name .. ": " .. tostring(err), vim.log.levels.ERROR)
        end
      end
    end

    local uv = vim.uv or vim.loop

    local function setup_watcher()
      if _G.ThemeSwitcher.fs_event then
        pcall(function()
          _G.ThemeSwitcher.fs_event:stop()
          _G.ThemeSwitcher.fs_event:close()
        end)
        _G.ThemeSwitcher.fs_event = nil
      end

      vim.fn.mkdir(state_dir, "p")
      if vim.fn.filereadable(theme_file) == 0 then
        local init_f = io.open(theme_file, "w")
        if init_f then
          init_f:write("${colorscheme}\n")
          init_f:close()
        end
      end

      local handle = uv.new_fs_event()
      _G.ThemeSwitcher.fs_event = handle

      handle:start(theme_file, {}, function(err, filename, events)
        if err then return end

        if events and events.rename then
          vim.defer_fn(setup_watcher, 50)
        end

        vim.schedule(function()
          _G.ThemeSwitcher.reload()
        end)
      end)
    end

    setup_watcher()

    _G.ThemeSwitcher.reload()

    vim.api.nvim_create_user_command("ReloadTheme", function() _G.ThemeSwitcher.reload(true) end, {})
  '';

  themeSettings = let
    currentTheme =
      if junaAllThemes ? "${colorscheme}" && junaAllThemes."${colorscheme}" ? nvim
      then junaAllThemes."${colorscheme}"
      else
        lib.warn "Default colorscheme '${colorscheme}' has no nvim configuration; falling back to default." {
          nvim = {
            name = "default";
            settings = "";
          };
          colors = {
            base00 = "NONE";
            base01 = "NONE";
          };
        };
  in ''
    ${lib.concatStringsSep "\n" (lib.filter (s: s != "") (map (theme: theme.nvim.settings or "") (builtins.attrValues nvimThemes)))}
    colorscheme ${currentTheme.nvim.name}

    highlight Normal guibg=${currentTheme.colors.base00}
    highlight NormalFloat guibg=${currentTheme.colors.base01}
    highlight SignColumn guibg=${currentTheme.colors.base00}

    ReloadTheme
  '';

  themePlugins = warnAll (map (theme: theme.nvim.package) (builtins.attrValues nvimThemes));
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
}
