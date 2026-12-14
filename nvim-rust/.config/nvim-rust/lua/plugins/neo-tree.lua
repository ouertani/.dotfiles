-- File explorer, set up like LazyVim's (keys and options).

-- Project root, like LazyVim.root(): workspace of the LSP attached to the buffer, else the git
-- root, else the cwd.
local function root()
	local buf = vim.api.nvim_get_current_buf()
	for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
		if client.root_dir then
			return client.root_dir
		end
	end
	return vim.fs.root(buf, ".git") or vim.uv.cwd()
end

require("neo-tree").setup({
	sources = { "filesystem", "buffers", "git_status" },
	open_files_do_not_replace_types = { "terminal", "Trouble", "trouble", "qf", "Outline" },
	filesystem = {
		bind_to_cwd = false,
		follow_current_file = { enabled = true },
		use_libuv_file_watcher = true,
		-- `:e <dir>` shows the directory in the tree on the right (the only tree, not a second one
		-- in the current window); `nvim <dir>` shows the dashboard, see init.lua
		hijack_netrw_behavior = "open_default",
		-- show dotfiles and gitignored files, dimmed (instead of "(n hidden items)")
		filtered_items = { visible = true },
	},
	window = {
		-- on the right of the screen (LazyVim: left)
		position = "right",
		mappings = {
			["l"] = "open",
			["h"] = "close_node",
			["<space>"] = "none",
			["Y"] = {
				function(state)
					local node = state.tree:get_node()
					local path = node:get_id()
					vim.fn.setreg("+", path, "c")
				end,
				desc = "Copy Path to Clipboard",
			},
			["O"] = {
				function(state)
					vim.ui.open(state.tree:get_node().path)
				end,
				desc = "Open with System Application",
			},
			["P"] = { "toggle_preview", config = { use_float = false } },
		},
	},
	default_component_configs = {
		indent = {
			with_expanders = true,
			expander_collapsed = "",
			expander_expanded = "",
			expander_highlight = "NeoTreeExpander",
		},
		git_status = {
			symbols = {
				unstaged = "󰄱",
				staged = "󰱒",
			},
		},
	},
})

local function toggle(dir)
	return function()
		require("neo-tree.command").execute({ toggle = true, dir = dir and dir() })
	end
end

vim.keymap.set("n", "<leader>fe", toggle(root), { desc = "Explorer NeoTree (Root Dir)" })
vim.keymap.set("n", "<leader>fE", toggle(vim.uv.cwd), { desc = "Explorer NeoTree (cwd)" })
vim.keymap.set("n", "<leader>e", "<leader>fe", { desc = "Explorer NeoTree (Root Dir)", remap = true })
vim.keymap.set("n", "<leader>E", "<leader>fE", { desc = "Explorer NeoTree (cwd)", remap = true })
vim.keymap.set("n", "<leader>ge", function()
	require("neo-tree.command").execute({ source = "git_status", toggle = true })
end, { desc = "Git Explorer" })
vim.keymap.set("n", "<leader>be", function()
	require("neo-tree.command").execute({ source = "buffers", toggle = true })
end, { desc = "Buffer Explorer" })

-- Refresh the git status in the tree after lazygit exits
vim.api.nvim_create_autocmd("TermClose", {
	group = vim.api.nvim_create_augroup("UserNeoTree", {}),
	pattern = "*lazygit",
	callback = function()
		if package.loaded["neo-tree.sources.git_status"] then
			require("neo-tree.sources.git_status").refresh()
		end
	end,
})
