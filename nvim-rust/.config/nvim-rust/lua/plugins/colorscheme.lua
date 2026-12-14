-- Colorschemes: catppuccin (default, set up below), tokyonight, kanagawa, rose-pine, gruvbox,
-- gruvbox-material, nord (installed in pack.lua); the picker also lists Neovim's built-in ones.
-- The last one picked with <leader>uC is restored on startup.

-- catppuccin: setup must be called before loading the colorscheme
require("catppuccin").setup({
	flavour = "mocha", -- latte, frappe, macchiato, mocha
	background = { -- :h background
		light = "latte",
		dark = "mocha",
	},
	transparent_background = true, -- disables setting the background color.
	show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
	term_colors = false, -- sets terminal colors (e.g. `g:terminal_color_0`)
	dim_inactive = {
		enabled = false, -- dims the background color of inactive window
		shade = "dark",
		percentage = 0.15, -- percentage of the shade to apply to the inactive window
	},
	no_italic = false, -- Force no italic
	no_bold = false, -- Force no bold
	no_underline = false, -- Force no underline
	styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
		comments = { "italic" }, -- Change the style of comments
		conditionals = { "italic" },
		loops = {},
		functions = {},
		keywords = {},
		strings = {},
		variables = {},
		numbers = {},
		booleans = {},
		properties = {},
		types = {},
		operators = {},
	},
	color_overrides = {},
	-- transparent_background also clears the background of floating windows, but not of their
	-- borders: give the popups (telescope, which-key, completion, hover, lazygit...) the solid
	-- "mantle" background of their borders, like the non-transparent theme in LazyVim.
	custom_highlights = function(c)
		local float = { fg = c.text, bg = c.mantle }
		local border = { fg = c.blue, bg = c.mantle }
		return {
			NormalFloat = float,
			FloatBorder = border,
			FloatTitle = { fg = c.subtext0, bg = c.mantle },
			Pmenu = { fg = c.overlay2, bg = c.mantle },
			TelescopeNormal = float,
			TelescopeBorder = border,
			TelescopePromptNormal = float,
			TelescopePromptBorder = border,
			TelescopeResultsNormal = float,
			TelescopeResultsBorder = border,
			TelescopePreviewNormal = float,
			TelescopePreviewBorder = border,
			WhichKeyNormal = float,
			WhichKeyBorder = border,
			BlinkCmpMenu = { fg = c.overlay2, bg = c.mantle },
			BlinkCmpMenuBorder = border,
			BlinkCmpDoc = float,
			BlinkCmpDocBorder = border,
			BlinkCmpSignatureHelp = float,
			BlinkCmpSignatureHelpBorder = border,
		}
	end,
	auto_integrations = true,
})

local default = "catppuccin"
local state_file = vim.fn.stdpath("state") .. "/colorscheme"

local saved = vim.uv.fs_stat(state_file) and vim.fn.readfile(state_file)[1]
if not (saved and pcall(vim.cmd.colorscheme, saved)) then
	vim.cmd.colorscheme(default)
end

-- Remember the colorscheme. The picker preview also fires ColorScheme, but it ends by applying
-- the picked one (or restoring the previous one on cancel), so the last event wins.
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("UserColorscheme", {}),
	desc = "Save the colorscheme for the next start",
	callback = function(ev)
		-- only changes made in a UI after startup: not the startup one, not headless runs (no
		-- terminal background detection there, so catppuccin would pick its light flavour)
		if vim.v.vim_did_enter == 1 and #vim.api.nvim_list_uis() > 0 then
			vim.fn.writefile({ ev.match }, state_file)
		end
	end,
})

vim.keymap.set("n", "<leader>uC", function()
	require("telescope.builtin").colorscheme({ enable_preview = true })
end, { desc = "Colorscheme with Preview" })
