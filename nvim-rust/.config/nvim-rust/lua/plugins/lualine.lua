-- Statusline laid out like LazyVim's: one global statusline (laststatus=3), hidden on the
-- dashboard, with the default lualine separators.
vim.o.laststatus = 3

require("lualine").setup({
	options = {
		-- follows the current colorscheme (<leader>uC)
		theme = "auto",
		globalstatus = true,
		disabled_filetypes = { statusline = { "snacks_dashboard" } },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = {
			{
				"diagnostics",
				symbols = { error = " ", warn = " ", info = " ", hint = " " },
			},
			{ "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
			{ "filename", path = 1, symbols = { modified = " ●", readonly = " 󰌾", unnamed = "" } },
		},
		lualine_x = {
			{
				"diff",
				symbols = { added = " ", modified = " ", removed = " " },
				source = function()
					local gitsigns = vim.b.gitsigns_status_dict
					if gitsigns then
						return { added = gitsigns.added, modified = gitsigns.changed, removed = gitsigns.removed }
					end
				end,
			},
		},
		lualine_y = {
			{ "progress", separator = " ", padding = { left = 1, right = 0 } },
			{ "location", padding = { left = 0, right = 1 } },
		},
		lualine_z = {
			function()
				return " " .. os.date("%R")
			end,
		},
	},
	-- neo-tree, trouble, quickfix... get their own short statusline in place of the file one
	extensions = { "neo-tree", "trouble", "quickfix", "nvim-dap-ui", "man" },
})
