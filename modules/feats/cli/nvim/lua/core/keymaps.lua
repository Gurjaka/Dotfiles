local opts = { noremap = true, silent = true }

-- General
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })
vim.keymap.set("n", "<leader>td", "<cmd>TodoTelescope<cr>", { desc = "List TODOs (Telescope)" })
vim.keymap.set("n", "<leader>tq", "<cmd>TodoQuickFix<cr>", { desc = "List TODOs (Quickfix)" })
vim.keymap.set("n", "<leader>tt", "<cmd>lua MiniFiles.open()<cr>", { desc = "Open mini files" })
vim.keymap.set("n", "gh", "<cmd>ClangdSwitchSourceHeader<cr>", { desc = "Switch C/C++ header" })

-- Run file
vim.keymap.set("n", "<leader>r", function()
	local file = vim.fn.expand("%:p")
	if file == "" then
		vim.notify("No file to run", vim.log.levels.ERROR)
		return
	end

	local filetype = vim.bo.filetype
	local filename = vim.fn.expand("%:t")
	local extension = vim.fn.expand("%:e")
	local dir = vim.fn.expand("%:p:h")

	-- Define commands for different file types
	local commands = {
		-- By filetype
		python = "python3 " .. vim.fn.shellescape(filename),
		javascript = "node " .. vim.fn.shellescape(filename),
		typescript = "npx tsx " .. vim.fn.shellescape(filename),
		lua = "lua " .. vim.fn.shellescape(filename),
		zig = "zig run " .. vim.fn.shellescape(filename),
		rust = "cargo run",
		go = "go run " .. vim.fn.shellescape(filename),
		c = "gcc " .. vim.fn.shellescape(filename) .. " -o /tmp/output -Wall -Wextra -std=c99 && /tmp/output",
		cpp = "g++ " .. vim.fn.shellescape(filename) .. " -o /tmp/output && /tmp/output",
		java = "javac " .. vim.fn.shellescape(filename) .. " && java " .. vim.fn.fnamemodify(filename, ":r"),
		sh = "bash " .. vim.fn.shellescape(filename),
		zsh = "zsh " .. vim.fn.shellescape(filename),
		ruby = "ruby " .. vim.fn.shellescape(filename),
		perl = "perl " .. vim.fn.shellescape(filename),
		php = "php " .. vim.fn.shellescape(filename),
		r = "Rscript " .. vim.fn.shellescape(filename),
		julia = "julia " .. vim.fn.shellescape(filename),
		dart = "dart " .. vim.fn.shellescape(filename),
		swift = "swift " .. vim.fn.shellescape(filename),
	}

	-- Fallback extension mapping
	local extension_commands = {
		py = "python3 " .. vim.fn.shellescape(filename),
		js = "node " .. vim.fn.shellescape(filename),
		ts = "npx tsx " .. vim.fn.shellescape(filename),
		lua = "lua " .. vim.fn.shellescape(filename),
		zig = "zig run " .. vim.fn.shellescape(filename),
		go = "go run " .. vim.fn.shellescape(filename),
		c = "gcc " .. vim.fn.shellescape(filename) .. " -o /tmp/output && /tmp/output",
		cpp = "g++ " .. vim.fn.shellescape(filename) .. " -o /tmp/output && /tmp/output",
		cc = "g++ " .. vim.fn.shellescape(filename) .. " -o /tmp/output && /tmp/output",
		java = "javac " .. vim.fn.shellescape(filename) .. " && java " .. vim.fn.fnamemodify(filename, ":r"),
		sh = "bash " .. vim.fn.shellescape(filename),
		rb = "ruby " .. vim.fn.shellescape(filename),
		pl = "perl " .. vim.fn.shellescape(filename),
		php = "php " .. vim.fn.shellescape(filename),
		r = "Rscript " .. vim.fn.shellescape(filename),
		jl = "julia " .. vim.fn.shellescape(filename),
		dart = "dart " .. vim.fn.shellescape(filename),
		swift = "swift " .. vim.fn.shellescape(filename),
	}

	-- Try filetype first, then extension
	local cmd = commands[filetype] or extension_commands[extension]

	if not cmd then
		vim.notify(
			"No run command configured for filetype: " .. filetype .. " (." .. extension .. ")",
			vim.log.levels.WARN
		)
		return
	end

	vim.notify("Running " .. filename .. " (" .. filetype .. ")")

	-- Create floating window for terminal
	local width = math.ceil(vim.o.columns * 0.8)
	local height = math.ceil(vim.o.lines * 0.8)
	local row = math.ceil((vim.o.lines - height) / 2)
	local col = math.ceil((vim.o.columns - width) / 2)

	local buf = vim.api.nvim_create_buf(false, true)
	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = row,
		col = col,
		border = "rounded",
		title = " Running: " .. filename .. " ",
		title_pos = "center",
	})

	-- Change to file directory and run command
	vim.fn.termopen("cd " .. vim.fn.shellescape(dir) .. " && " .. cmd, {
		on_exit = function(_, exit_code)
			if exit_code == 0 then
				print("Process completed successfully")
			else
				print("Process exited with code: " .. exit_code)
			end
		end,
	})
	vim.cmd("startinsert")

	-- Close with 'q' in normal mode
	vim.api.nvim_buf_set_keymap(buf, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
end, { desc = "Run current file in floating terminal" })

-- Kabra live preview for markdown
local M = {}
local kabra_job = nil
local server_job = nil
local out_dir = "/tmp/kabra-preview"
local port = 7331

local function pick_page(name)
	local pages = vim.fn.globpath(out_dir, "**/*.html", false, true)
	table.sort(pages)
	local function rel(p)
		return p:sub(#out_dir + 2)
	end
	for _, p in ipairs(pages) do
		if vim.fn.fnamemodify(p, ":t:r") == name then
			return rel(p)
		end
	end
	return pages[1] and rel(pages[1]) or nil
end

local function port_open(cb)
	local tcp = vim.uv.new_tcp()
	tcp:connect("127.0.0.1", port, function(err)
		tcp:close()
		cb(err == nil)
	end)
end

local function open_when_ready(name, tries)
	local page = pick_page(name)
	if not page then
		if tries > 0 then
			vim.defer_fn(function()
				open_when_ready(name, tries - 1)
			end, 200)
		else
			vim.notify("Kabra produced no HTML files", vim.log.levels.WARN)
		end
		return
	end

	port_open(function(ok)
		vim.schedule(function()
			if ok then
				vim.system({ "xdg-open", ("http://localhost:%d/%s"):format(port, page) })
			elseif tries > 0 then
				vim.defer_fn(function()
					open_when_ready(name, tries - 1)
				end, 200)
			else
				vim.notify("live-server never started on port " .. port, vim.log.levels.ERROR)
			end
		end)
	end)
end

function M.start()
	if kabra_job or server_job then
		vim.notify("Kabra preview is already running!", vim.log.levels.WARN)
		return
	end

	local name = vim.fn.expand("%:t:r")

	-- clear stale pages from previous sessions
	vim.fn.delete(out_dir, "rf")
	vim.fn.mkdir(out_dir, "p")

	local cmd = { "kabra", "--src=./", "--out=" .. out_dir, "--watch" }
	if vim.fn.isdirectory("./assets") == 1 then
		table.insert(cmd, 2, "--assets=./assets/")
	end
	kabra_job = vim.fn.jobstart(cmd, { detach = false })

	server_job = vim.fn.jobstart({ "live-server", out_dir, "--port=" .. port, "--hard" }, { detach = false })

	open_when_ready(name, 15)
end

function M.stop()
	if kabra_job then
		vim.fn.jobstop(kabra_job)
		kabra_job = nil
	end
	if server_job then
		vim.fn.jobstop(server_job)
		server_job = nil
	end
	vim.notify("Kabra preview stopped.", vim.log.levels.INFO)
end

vim.api.nvim_create_user_command("KabraPreview", M.start, {})
vim.api.nvim_create_user_command("KabraStop", M.stop, {})

return M
