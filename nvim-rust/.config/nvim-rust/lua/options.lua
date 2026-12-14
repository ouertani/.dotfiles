-- Make line numbers default
vim.opt.number = true
-- Add relative line numbers, to help with jumping.
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.swapfile = false
vim.opt.backup = false
-- Save undo history
vim.opt.undofile = true

-- Share yank / delete / paste with the system clipboard (like LazyVim). Not over SSH: there the
-- terminal's own copy / paste (OSC 52) is used.
vim.opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"

-- keep the cursor line centered (from the LazyVim config)
vim.opt.scrolloff = 999
-- 0.13: also at the end of the file
vim.opt.scrolloffpad = 1
-- highlight the cursor line (LazyVim default)
vim.opt.cursorline = true
-- no `~` on the lines after the end of the buffer (like LazyVim)
vim.opt.fillchars = { eob = " " }
vim.opt.signcolumn = "yes"

-- Open files with all folds open (folds come from treesitter, see plugins/treesitter.lua)
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

vim.opt.grepprg = "rg --vimgrep --no-heading --smart-case"
vim.opt.grepformat = "%f:%l:%c:%m"

vim.opt.winborder = "rounded"
-- 0.12: rounded border on Neovim's own popup menu too (e.g. command-line completion)
vim.opt.pumborder = "rounded"
-- 0.13: no "1 change; before #12..." message on each undo / redo
vim.opt.shortmess:append("u")
-- 0.13: preview window commands (:pedit, :ptag, ...) open in a float (border from 'winborder')
vim.opt.previewpopup = "height:15,width:80"
-- 0.13: ephemeral messages in the ui2 msg window (see init.lua) stay 4s, `g<` shows them all
-- (appended: the default also has progress:c, for progress messages)
vim.opt.messagesopt:append("timeout:4000")
-- Diagnostics: full message as virtual lines under the cursor line, short virtual text on the
-- other lines (<leader>uv switches back to virtual text only).
vim.diagnostic.config({
	virtual_text = { current_line = false },
	-- 0.13 overflow: wrap long messages even when 'wrap' is off (the default "auto" only wraps
	-- with 'wrap' on, and scrolls horizontally otherwise)
	virtual_lines = { current_line = true, overflow = "wrap" },
})
-- current_line diagnostics, CursorHold and swap writes wait for this (default 4000 ms)
vim.opt.updatetime = 250

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
-- tabs are shown as blank space; only trailing spaces and non-breaking spaces are marked
vim.opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- 0.13: briefly highlight yanked and put text (vim.hl.hl_op replaces vim.hl.on_yank)
local hl_op_group = vim.api.nvim_create_augroup("UserHighlightOp", {})
vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
	group = hl_op_group,
	desc = "Highlight yanked / put text",
	callback = function()
		vim.hl.hl_op({ higroup = "Visual", timeout = 200 })
	end,
})
