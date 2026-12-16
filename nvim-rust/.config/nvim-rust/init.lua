-- Neovim 0.13 UI (`:help ui2`, experimental): the built-in message and cmdline layer, replaces
-- noice.nvim. With 'cmdheight' 0, the cmdline overlays the bottom of the screen when typing, and
-- messages go to the "msg" window (ephemeral, bottom right). `g<` opens the message pager.
-- Enabled first, so messages from the plugins installation already use it.
vim.o.cmdheight = 0

-- The msg window (bottom right, e.g. "AutoSaved"): just the text, without a border or a
-- background of its own (the editor's background shows through). ui2 fires FileType "msg" with
-- the window as context to let us restyle it.
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserMsgWindow", {}),
	pattern = "msg",
	callback = function()
		vim.api.nvim_win_set_config(0, { border = "none" })
		-- keep ui2's own settings (no search highlight in messages)
		vim.wo.winhighlight = "Search:,CurSearch:,IncSearch:,NormalFloat:Normal"
	end,
})

require("vim._core.ui2").enable({
	msg = {
		targets = "msg",
	},
})

-- Make sure to set `mapleader` before loading plugins so your mappings are correct
vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- unused built-in plugins, not loaded at startup (from the LazyVim config; :TOhtml is already
-- loaded on demand in 0.13)
vim.g.loaded_gzip = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_tutor_mode_plugin = 1
vim.g.loaded_nvim_zip_plugin = true

-- 0.13 built-in directory listing off: neo-tree shows directories (`:e <dir>`)
vim.g.loaded_nvim_dir_plugin = true

-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- remote plugin providers: no plugin here uses them (all Lua), off so :checkhealth does not warn
-- about the missing neovim npm / perl / python / ruby packages
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

-- yes
vim.g.have_nerd_font = true

-- `nvim <dir>`: start in that directory, on the dashboard, like a plain `nvim` there. The
-- directory buffer already exists (not loaded yet) while init.lua runs: replace it with an empty
-- one, so neither the directory listing nor neo-tree take the window.
if vim.fn.argc() == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
	local dir_buf = vim.api.nvim_get_current_buf()
	vim.cmd.cd(vim.fn.fnameescape(vim.fn.argv(0)))
	vim.cmd("silent! argdelete *")
	vim.cmd.enew()
	vim.api.nvim_buf_delete(dir_buf, { force = true })
	-- snacks only opens the dashboard by itself in buffer 1 (see plugins/dashboard.lua)
	vim.g.dashboard_on_start = true
end

-- files loaded from ~/.config/nvim-rust/lua: options first (like LazyVim), then the plugins, then
-- the keymaps (they use Snacks)
require("options")
require("pack")
require("remap")
