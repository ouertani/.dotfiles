-- Colorschemes (installed in pack.lua), with the options of the LazyVim config. The default is
-- gruvbox-material (dark, hard contrast); the last one picked with <leader>uC is restored on
-- startup. The picker also lists Neovim's built-in colorschemes.
-- Installed: catppuccin, tokyonight, kanagawa, rose-pine, gruvbox, gruvbox-material, nord,
-- everforest, nightfox, onedarkpro, github, papercolor, vscode, quietlight, koda.

-- catppuccin (setup must be called before loading the colorscheme)
require("catppuccin").setup({
	flavour = "latte", -- latte, frappe, macchiato, mocha
	background = { -- :h background
		light = "latte",
		dark = "mocha",
	},
	transparent_background = false,
	show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
	term_colors = false, -- sets terminal colors (e.g. `g:terminal_color_0`)
	dim_inactive = {
		enabled = false, -- dims the background color of inactive window
		shade = "dark",
		percentage = 0.15, -- percentage of the shade to apply to the inactive window
	},
	styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
		comments = { "italic" },
		conditionals = { "italic" },
	},
	-- white latte (from the LazyVim config)
	color_overrides = {
		latte = {
			base = "#ffffff",
			mantle = "#f8f9fa",
			crust = "#f1f3f5",
		},
	},
	auto_integrations = true,
})

require("kanagawa").setup({ theme = "lotus" })
require("rose-pine").setup({ variant = "dawn" })
require("github-theme").setup({ options = { transparent = false } })
require("vscode").setup({
	style = "light",
	transparent = false,
	italic_comments = true,
	disable_nvimtree_bg = false,
	group_overrides = {
		LineNr = { fg = "#237893" },
		CursorLine = { bg = "#f3f3f3" },
		CursorLineNr = { fg = "#0b216f", bold = true },
	},
})

-- everforest and gruvbox-material are configured with globals
vim.g.everforest_background = "soft"
vim.g.gruvbox_material_enable_italic = 0
vim.g.gruvbox_material_enable_bold = 0
vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_foreground = "material"
vim.g.gruvbox_material_custom_colors_override = {
	grey0 = { "#a89984", "246" },
	grey1 = { "#928374", "245" },
	fg0 = { "#fbf1c7", "229" },
}

local group = vim.api.nvim_create_augroup("UserColorscheme", {})

-- gruvbox-material: always dark, with clearer selection, cursor line and popup selection
vim.api.nvim_create_autocmd("ColorSchemePre", {
	group = group,
	pattern = "gruvbox-material",
	callback = function()
		vim.o.background = "dark"
	end,
})
vim.api.nvim_create_autocmd("ColorScheme", {
	group = group,
	pattern = "gruvbox-material",
	callback = function()
		vim.api.nvim_set_hl(0, "CursorLine", { bg = "#3c3836", bold = true })
		vim.api.nvim_set_hl(0, "Visual", { bg = "#504945", fg = "#fbf1c7" })
		vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#504945", fg = "#fbf1c7", bold = true })
		vim.api.nvim_set_hl(0, "TelescopeSelection", { bg = "#3c3836", bold = true })
	end,
})

-- restore the last picked colorscheme
local default = "gruvbox-material"
local state_file = vim.fn.stdpath("state") .. "/colorscheme"

local saved = vim.uv.fs_stat(state_file) and vim.fn.readfile(state_file)[1]
if not (saved and pcall(vim.cmd.colorscheme, saved)) then
	vim.cmd.colorscheme(default)
end

-- Remember the colorscheme. The picker preview also fires ColorScheme, but it ends by applying
-- the picked one (or restoring the previous one on cancel), so the last event wins.
vim.api.nvim_create_autocmd("ColorScheme", {
	group = group,
	desc = "Save the colorscheme for the next start",
	callback = function(ev)
		-- only changes made in a UI after startup, not the startup one or headless runs
		if vim.v.vim_did_enter == 1 and #vim.api.nvim_list_uis() > 0 then
			vim.fn.writefile({ ev.match }, state_file)
		end
	end,
})

vim.keymap.set("n", "<leader>uC", function()
	require("telescope.builtin").colorscheme({ enable_preview = true })
end, { desc = "Colorscheme with Preview" })
