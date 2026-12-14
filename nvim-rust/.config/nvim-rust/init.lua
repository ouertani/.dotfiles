-- Neovim 0.13 UI (`:help ui2`, experimental): the built-in message and cmdline layer, replaces
-- noice.nvim. With 'cmdheight' 0, the cmdline overlays the bottom of the screen when typing, and
-- messages go to the "msg" window (ephemeral, bottom right). `g<` opens the message pager.
-- Enabled first, so messages from the plugins installation already use it.
vim.o.cmdheight = 0
require("vim._core.ui2").enable({
	msg = {
		targets = "msg",
	},
})

-- Make sure to set `mapleader` before loading plugins so your mappings are correct
vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

-- yes
vim.g.have_nerd_font = true

-- files loaded from ~/.config/nvim/lua folder
require("pack")
require("remap")
require("set")
