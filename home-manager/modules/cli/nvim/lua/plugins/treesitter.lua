require 'nvim-treesitter'.setup {
  sync_install = false,
  -- Parsers are installed externally via Nix
  ensure_installed = {},

  -- Do not auto-install missing parsers
  auto_install = false,
  ignore_install = {},

  highlight = {
    enable = true,
    disable = { "nix", "html" },
    additional_vim_regex_highlighting = false,
  },

  indent = { enable = true },
  fold = { enable = false }, -- optional; leave off if you don’t like code folding
}

