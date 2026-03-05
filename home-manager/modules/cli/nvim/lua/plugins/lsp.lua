local capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if cmp_ok then
	capabilities = vim.tbl_deep_extend("force", capabilities, cmp_nvim_lsp.default_capabilities())
end

local servers = {
	clangd = {
		cmd = {
			"clangd",
			"--background-index",
			"--clang-tidy",
			"--offset-encoding=utf-16",
			"--malloc-trim",
			"-j=4",
			"--header-insertion=iwyu",
			"--completion-style=detailed",
		},
		root_dir = vim.fs.root(0, { "compile_commands.json", ".git" }),
	},
	nixd = {
		settings = {
			nixd = { formatting = { command = { "alejandra" } } },
		},
	},
	lua_ls = {
		settings = {
			Lua = {
				runtime = { version = "LuaJIT" },
				diagnostics = {
					globals = { "vim" },
					disable = { "missing-fields" },
				},
				workspace = {
					library = { vim.env.VIMRUNTIME },
					checkThirdParty = false,
				},
				telemetry = { enable = false },
				completion = { callSnippet = "Replace" },
			},
		},
	},
	gopls = {
		settings = {
			gopls = {
				gofumpt = true,
				codelenses = {
					gc_details = false,
					generate = true,
					regenerate_cgo = true,
					test = true,
					tidy = true,
					upgrade_dependency = true,
					vendor = true,
				},
				hints = {
					assignVariableTypes = true,
					compositeLiteralFields = true,
					compositeLiteralTypes = true,
					constantValues = true,
					functionTypeParameters = true,
					parameterNames = true,
					rangeVariableTypes = true,
				},
				analyses = {
					unusedparams = true,
				},
				staticcheck = true,
			},
		},
	},
	pyright = {
		settings = {
			python = {
				analysis = {
					typeCheckingMode = "basic",
					autoSearchPaths = true,
					useLibraryCodeForTypes = true,
				},
			},
		},
	},
	zls = {
		settings = {
			zls = {
				enable_autofix = true,
				enable_snippets = true,
				warn_style = true,
				enable_build_on_save = true,
				build_on_save_step = "test",
			},
		},
	},
}

vim.lsp.handlers["textDocument/hover"] = {
	border = "rounded",
}

vim.lsp.handlers["textDocument/signatureHelp"] = {
	border = "rounded",
}

for name, config in pairs(servers) do
	if type(config) == "table" then
		config.capabilities = vim.tbl_deep_extend("force", capabilities, config.capabilities or {})
		vim.lsp.config(name, config)
		vim.lsp.enable(name)
	end
end

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
		end

		-- Navigation
		map("n", "gd", vim.lsp.buf.definition, "Go to definition")
		map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
		map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
		map("n", "gt", vim.lsp.buf.type_definition, "Go to type definition")
		map("n", "gr", vim.lsp.buf.references, "References")

		-- Documentation
		map("n", "K", vim.lsp.buf.hover, "Hover docs")
		map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")

		-- Actions
		map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
		map("n", "<leader>f", function()
			vim.lsp.buf.format({ async = true })
		end, "Format")

		-- Diagnostics
		map("n", "<leader>e", vim.diagnostic.open_float, "Show diagnostic")
		map("n", "<leader>q", vim.diagnostic.setloclist, "Diagnostics to loclist")

		-- Workspace
		map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
		map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")
		map("n", "<leader>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, "List workspace folders")

		-- Inlay hints toggle
		if client and client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
			map("n", "<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
			end, "Toggle inlay hints")
		end

		-- Clangd-specific mappings
		if client and client.name == "clangd" then
			map("n", "gh", function()
				local params = { uri = vim.uri_from_bufnr(0) }
				client:request("textDocument/switchSourceHeader", params, function(err, result)
					if err then
						vim.notify("Error switching header/source: " .. tostring(err), vim.log.levels.ERROR)
						return
					end
					if result then
						vim.cmd.edit(vim.uri_to_fname(result))
					end
				end, bufnr)
			end, "Switch C/C++ header")
		end

		-- Document highlight on cursor hold
		if client and client:supports_method("textDocument/documentHighlight") then
			local highlight_group = vim.api.nvim_create_augroup("LspDocumentHighlight_" .. bufnr, {})
			vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
				buffer = bufnr,
				group = highlight_group,
				callback = vim.lsp.buf.document_highlight,
			})
			vim.api.nvim_create_autocmd("CursorMoved", {
				buffer = bufnr,
				group = highlight_group,
				callback = vim.lsp.buf.clear_references,
			})
		end
	end,
})

vim.diagnostic.config({
	virtual_text = { prefix = "●" },
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
})

local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }

-- Construct the signs table for the config
local diagnostic_signs = {}
for type, icon in pairs(signs) do
	diagnostic_signs[type] = {
		text = icon,
		texthl = "DiagnosticSign" .. type,
		numhl = "DiagnosticSign" .. type,
	}
end

-- Apply globally once
vim.diagnostic.config({
	signs = {
		values = diagnostic_signs,
	},
})
