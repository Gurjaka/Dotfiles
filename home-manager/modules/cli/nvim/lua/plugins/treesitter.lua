require("nvim-treesitter").setup({
	sync_install = false,
	ensure_installed = {},
	auto_install = false,

	highlight = {
		enable = true,
		disable = { "nix", "html" },
		additional_vim_regex_highlighting = false,
	},

	indent = { enable = true },

	-- Just incremental selection (built-in, no deps)
	incremental_selection = {
		enable = true,
		keymaps = {
			init_selection = "<CR>",
			node_incremental = "<CR>",
			node_decremental = "<BS>",
		},
	},
})
