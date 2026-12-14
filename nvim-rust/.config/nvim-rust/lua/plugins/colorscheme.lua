-- Colorscheme: the last one picked with <leader>uC is restored on startup (catppuccin by default).
-- Installed: catppuccin, tokyonight, kanagawa, rose-pine, gruvbox, gruvbox-material, nord
-- (see pack.lua); the picker also lists Neovim's built-in colorschemes.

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
		vim.fn.writefile({ ev.match }, state_file)
	end,
})

vim.keymap.set("n", "<leader>uC", function()
	require("telescope.builtin").colorscheme({ enable_preview = true })
end, { desc = "Colorscheme with Preview" })
