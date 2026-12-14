require("lualine").setup({
	options = {
		theme = "catppuccin-nvim",
		disabled_filetypes = {
			"neo-tree",
			"dashboard",
			-- trouble
			"trouble",
			"qf",
			-- undotree
			"undotree",
			"diff",
			-- diffview
			"DiffviewFiles",
		},
		component_separators = { left = "", right = "" },
		section_separators = { left = "", right = "" },
	},
	sections = {
		lualine_a = { { "mode", separator = { left = "", right = "" } } },
		lualine_b = { "branch", "diff", "diagnostics" },
		lualine_c = { "filename" },
		lualine_x = { "encoding", "fileformat", "filetype" },
		lualine_y = { "progress" },
		lualine_z = { { "location", separator = { right = "" } } },
	},
})
