local cmp = require("cmp")
local luasnip = require("luasnip")

require("luasnip.loaders.from_vscode").lazy_load()

local kind_icons = {
	Text = "󰉿",
	Method = "󰆧",
	Function = "󰊕",
	Constructor = "",
	Field = "󰜢",
	Variable = "󰀫",
	Class = "󰠱",
	Interface = "",
	Module = "",
	Property = "󰜢",
	Unit = "󰑭",
	Value = "󰎠",
	Enum = "",
	Keyword = "󰌋",
	Snippet = "",
	Color = "󰏘",
	File = "󰈙",
	Reference = "󰬦",
	Folder = "󰉋",
	EnumMember = "",
	Constant = "󰏿",
	Struct = "󰙅",
	Event = "",
	Operator = "󰆕",
	TypeParameter = "󰅲",
}

local has_words_before = function()
	local line, col = unpack(vim.api.nvim_win_get_cursor(0))
	return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match("%s") == nil
end

cmp.setup({
	snippet = {
		expand = function(args)
			luasnip.lsp_expand(args.body)
		end,
	},
	window = {
		completion = cmp.config.window.bordered({
			winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
		}),
		documentation = cmp.config.window.bordered({
			winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
		}),
	},
	mapping = cmp.mapping.preset.insert({
		["<C-b>"] = cmp.mapping.scroll_docs(-4),
		["<C-f>"] = cmp.mapping.scroll_docs(4),
		["<C-Space>"] = cmp.mapping.complete(),
		["<C-e>"] = cmp.mapping.abort(),
		["<CR>"] = cmp.mapping.confirm({ select = true }),

		["<S-Tab>"] = cmp.mapping(function(fallback)
			if cmp.visible() then
				cmp.select_prev_item()
			elseif luasnip.jumpable(-1) then
				luasnip.jump(-1)
			else
				fallback()
			end
		end, { "i", "s" }),
	}),

	sources = cmp.config.sources({
		{ name = "nvim_lsp", priority = 1000 },
		{ name = "luasnip", priority = 750 },
	}, {
		{ name = "buffer", priority = 500, keyword_length = 3 },
		{ name = "path", priority = 250 },
	}),

	-- Better formatting
	formatting = {
		fields = { "kind", "abbr", "menu" },
		format = function(entry, item)
			local icon = kind_icons[item.kind] or ""
			item.kind = string.format(" %s ", icon)

			local menu_icon = {
				nvim_lsp = "LSP",
				luasnip = "Snippet",
				buffer = "Buffer",
				path = "Path",
			}
			item.menu = string.format(" (%s)", menu_icon[entry.source.name] or entry.source.name)
			return item
		end,
	},

	-- Performance tweaks
	performance = {
		debounce = 60,
		throttle = 30,
		fetching_timeout = 500,
	},

	-- Experimental ghost text
	experimental = {
		ghost_text = {
			hl_group = "CmpGhostText",
		},
	},
})

-- Git commit completions
cmp.setup.filetype("gitcommit", {
	sources = cmp.config.sources({
		{ name = "git" },
	}, {
		{ name = "buffer" },
	}),
})

-- Command-line completion with better sources
cmp.setup.cmdline("/", {
	mapping = cmp.mapping.preset.cmdline(),
	sources = {
		{ name = "buffer" },
	},
})

cmp.setup.cmdline(":", {
	mapping = cmp.mapping.preset.cmdline(),
	sources = cmp.config.sources({
		{ name = "path" },
	}, {
		{ name = "cmdline", keyword_length = 2 },
	}),
})

-- Highlight for ghost text and match highlights
vim.api.nvim_set_hl(0, "CmpGhostText", { link = "Comment", default = true })
vim.api.nvim_set_hl(0, "CmpItemAbbrMatch", { link = "Special", default = true })
vim.api.nvim_set_hl(0, "CmpItemAbbrMatchFuzzy", { link = "Special", default = true })

-- Dynamic Highlight Groups linked to standard syntax items
local cmp_kinds = {
	Field = "Structure",
	Property = "Structure",
	Event = "Structure",
	Text = "String",
	Enum = "Type",
	Keyword = "Keyword",
	Constant = "Constant",
	Constructor = "Special",
	Reference = "Special",
	Function = "Function",
	Struct = "Structure",
	Class = "Type",
	Module = "PreProc",
	Operator = "Operator",
	Variable = "Identifier",
	File = "Directory",
	Unit = "Special",
	Snippet = "Special",
	Folder = "Directory",
	Method = "Function",
	Value = "Number",
	EnumMember = "Constant",
	Interface = "Type",
	TypeParameter = "Type",
}

for kind, link in pairs(cmp_kinds) do
	vim.api.nvim_set_hl(0, "CmpItemKind" .. kind, { link = link, default = true })
end
