local telescope = require("telescope")
telescope.setup({
	extensions = {
		["ui-select"] = {
			require("telescope.themes").get_dropdown({
				-- even more opts
			}),
		},
	},
	pickers = {
		-- show dotfiles (.env, .github...), but not the .git directory (from the LazyVim config)
		find_files = { hidden = true, file_ignore_patterns = { "^%.git/" } },
	},
})
telescope.load_extension("ui-select")
-- native sorter, skipped if the C library was not built
pcall(telescope.load_extension, "fzf")

-- Keymaps of LazyVim's telescope extra. "(Root Dir)": project root (util.lua), "(cwd)": Neovim's cwd.
local builtin = require("telescope.builtin")
local root = require("util").root
local map = vim.keymap.set

local function pick(name, opts)
	return function()
		opts = opts or {}
		local o = vim.deepcopy(opts)
		if o.root ~= false then
			o.cwd = o.cwd or root()
		end
		o.root = nil
		builtin[name](o)
	end
end

local function find_files_root()
	-- git_files inside a git repo (LazyVim's "auto"), find_files otherwise
	local dir = root()
	if vim.uv.fs_stat(dir .. "/.git") then
		builtin.git_files({ cwd = dir, show_untracked = true })
	else
		builtin.find_files({ cwd = dir })
	end
end

map("n", "<leader>,", pick("buffers", { sort_mru = true, sort_lastused = true, root = false }), { desc = "Switch Buffer" })
map("n", "<leader>/", pick("live_grep"), { desc = "Grep (Root Dir)" })
map("n", "<leader>:", builtin.command_history, { desc = "Command History" })
map("n", "<leader><space>", find_files_root, { desc = "Find Files (Root Dir)" })

-- find
map("n", "<leader>fb", pick("buffers", { sort_mru = true, sort_lastused = true, ignore_current_buffer = true, root = false }), { desc = "Buffers" })
map("n", "<leader>fB", pick("buffers", { root = false }), { desc = "Buffers (all)" })
map("n", "<leader>fc", pick("find_files", { cwd = vim.fn.stdpath("config") }), { desc = "Find Config File" })
map("n", "<leader>ff", find_files_root, { desc = "Find Files (Root Dir)" })
map("n", "<leader>fF", pick("find_files", { root = false }), { desc = "Find Files (cwd)" })
map("n", "<leader>fg", pick("git_files"), { desc = "Find Files (git-files)" })
map("n", "<leader>fr", pick("oldfiles", { root = false }), { desc = "Recent" })
map("n", "<leader>fR", pick("oldfiles", { cwd_only = true, root = false }), { desc = "Recent (cwd)" })

-- git
map("n", "<leader>gc", pick("git_commits"), { desc = "Commits" })
map("n", "<leader>gs", pick("git_status"), { desc = "Status" })

-- search
map("n", '<leader>s"', builtin.registers, { desc = "Registers" })
map("n", "<leader>s/", builtin.search_history, { desc = "Search History" })
map("n", "<leader>sa", builtin.autocommands, { desc = "Auto Commands" })
map("n", "<leader>sb", builtin.current_buffer_fuzzy_find, { desc = "Buffer" })
map("n", "<leader>sc", builtin.command_history, { desc = "Command History" })
map("n", "<leader>sC", builtin.commands, { desc = "Commands" })
map("n", "<leader>sd", function()
	builtin.diagnostics({ bufnr = 0 })
end, { desc = "Document Diagnostics" })
map("n", "<leader>sD", builtin.diagnostics, { desc = "Workspace Diagnostics" })
map("n", "<leader>sg", pick("live_grep"), { desc = "Grep (Root Dir)" })
map("n", "<leader>sG", pick("live_grep", { root = false }), { desc = "Grep (cwd)" })
map("n", "<leader>sh", builtin.help_tags, { desc = "Help Pages" })
map("n", "<leader>sH", builtin.highlights, { desc = "Search Highlight Groups" })
map("n", "<leader>sj", builtin.jumplist, { desc = "Jumplist" })
map("n", "<leader>sk", builtin.keymaps, { desc = "Key Maps" })
map("n", "<leader>sl", builtin.loclist, { desc = "Location List" })
map("n", "<leader>sM", builtin.man_pages, { desc = "Man Pages" })
map("n", "<leader>sm", builtin.marks, { desc = "Jump to Mark" })
map("n", "<leader>so", builtin.vim_options, { desc = "Options" })
map("n", "<leader>sR", builtin.resume, { desc = "Resume" })
map("n", "<leader>sq", builtin.quickfix, { desc = "Quickfix List" })
map("n", "<leader>sw", pick("grep_string", { word_match = "-w" }), { desc = "Word (Root Dir)" })
map("n", "<leader>sW", pick("grep_string", { root = false, word_match = "-w" }), { desc = "Word (cwd)" })
map("x", "<leader>sw", pick("grep_string"), { desc = "Selection (Root Dir)" })
map("x", "<leader>sW", pick("grep_string", { root = false }), { desc = "Selection (cwd)" })
map("n", "<leader>ss", builtin.lsp_document_symbols, { desc = "Goto Symbol" })
map("n", "<leader>sS", builtin.lsp_dynamic_workspace_symbols, { desc = "Goto Symbol (Workspace)" })
