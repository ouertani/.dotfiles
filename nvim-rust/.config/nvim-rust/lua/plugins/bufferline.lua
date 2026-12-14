-- Buffer tabline, set up like LazyVim's bufferline spec: hidden while only one buffer is open,
-- diagnostics on the tabs, offset next to neo-tree. <leader>bd / bo / bD / bb are in remap.lua.
require("bufferline").setup({
	-- catppuccin's bufferline theme while catppuccin is the colorscheme (re-evaluated by bufferline
	-- on each colorscheme change), bufferline's own colors with the other themes
	highlights = function()
		if (vim.g.colors_name or ""):find("catppuccin") then
			return require("catppuccin.special.bufferline").get_theme()()
		end
		return {}
	end,
	options = {
		close_command = function(n)
			Snacks.bufdelete(n)
		end,
		right_mouse_command = function(n)
			Snacks.bufdelete(n)
		end,
		diagnostics = "nvim_lsp",
		always_show_bufferline = false,
		diagnostics_indicator = function(_, _, diag)
			local ret = (diag.error and " " .. diag.error .. " " or "") .. (diag.warning and " " .. diag.warning or "")
			return vim.trim(ret)
		end,
		offsets = {
			{ filetype = "neo-tree", text = "Neo-tree", highlight = "Directory", text_align = "left" },
		},
	},
})

-- Fix bufferline when restoring a session (from LazyVim)
vim.api.nvim_create_autocmd("BufAdd", {
	group = vim.api.nvim_create_augroup("UserBufferline", {}),
	callback = function()
		vim.schedule(function()
			pcall(nvim_bufferline)
		end)
	end,
})

local map = vim.keymap.set
map("n", "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", { desc = "Toggle Pin" })
map("n", "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", { desc = "Delete Non-Pinned Buffers" })
map("n", "<leader>br", "<Cmd>BufferLineCloseRight<CR>", { desc = "Delete Buffers to the Right" })
map("n", "<leader>bl", "<Cmd>BufferLineCloseLeft<CR>", { desc = "Delete Buffers to the Left" })
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
map("n", "[b", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
map("n", "]b", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
map("n", "[B", "<cmd>BufferLineMovePrev<cr>", { desc = "Move buffer prev" })
map("n", "]B", "<cmd>BufferLineMoveNext<cr>", { desc = "Move buffer next" })
-- not in LazyVim: pick a buffer by letter
map("n", "<leader>bj", "<cmd>BufferLinePick<cr>", { desc = "Pick Buffer" })
