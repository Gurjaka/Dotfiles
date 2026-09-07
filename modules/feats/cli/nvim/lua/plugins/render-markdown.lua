require("render-markdown").setup({
	enabled = true,
	render_modes = true,
	max_file_size = 10.0,

	heading = {
		enabled = true,
		sign = true,
		icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
		signs = { "󰫎" },
		width = "content",
		left_pad = 0,
		right_pad = 2,
		min_width = 0,
		border = false,
		backgrounds = {},
	},

	code = {
		enabled = true,
		sign = false,
		style = "bordered",
		left_pad = 2,
		right_pad = 2,
		width = "block",
		border = "rounded",
		above = "▄",
		below = "▀",
		highlight = "RenderMarkdownCode",
	},

	bullet = {
		enabled = true,
		icons = { "●", "○", "◆", "◇" },
		left_pad = 0,
		right_pad = 1,
		highlight = "RenderMarkdownBullet",
	},

	checkbox = {
		enabled = true,
		position = "inline",
		unchecked = { icon = "󰄱 ", highlight = "RenderMarkdownUnchecked" },
		checked = { icon = "󰱒 ", highlight = "RenderMarkdownChecked" },
		custom = {
			todo = { raw = "[-]", rendered = "󰥔 ", highlight = "RenderMarkdownTodo" },
		},
	},

	quote = {
		enabled = true,
		icon = "▋",
		repeat_linebreak = false,
		highlight = "RenderMarkdownQuote",
	},

	pipe_table = {
		enabled = true,
		preset = "round",
		style = "full",
		cell = "padded",
		padding = 1,
		min_width = 0,
	},

	callout = {
		note = { raw = "[!NOTE]", rendered = "󰋽 Note", highlight = "RenderMarkdownInfo" },
		tip = { raw = "[!TIP]", rendered = "󰌶 Tip", highlight = "RenderMarkdownSuccess" },
		warning = { raw = "[!WARNING]", rendered = "󰀪 Warning", highlight = "RenderMarkdownWarn" },
		important = { raw = "[!IMPORTANT]", rendered = "󰅾 Important", highlight = "RenderMarkdownHint" },
	},

	inline_highlight = {
		enabled = true,
		highlight = "RenderMarkdownInlineCode",
	},
})

local function set_nord_markdown_headings()
	vim.api.nvim_set_hl(0, "@markup.heading.1.markdown", { link = "DiffText", bold = true })
	vim.api.nvim_set_hl(0, "RenderMarkdownH1", { link = "DiffText", bold = true })

	vim.api.nvim_set_hl(0, "@markup.heading.2.markdown", { link = "DiffChange", bold = true })
	vim.api.nvim_set_hl(0, "RenderMarkdownH2", { link = "DiffChange", bold = true })

	vim.api.nvim_set_hl(0, "@markup.heading.3.markdown", { link = "Search", bold = true })
	vim.api.nvim_set_hl(0, "RenderMarkdownH3", { link = "Search", bold = true })
end

vim.schedule(set_nord_markdown_headings)

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = function()
		vim.schedule(set_nord_markdown_headings)
	end,
})
