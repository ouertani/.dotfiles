require("barbar").setup({
	animation = false,
	-- like LazyVim's bufferline: hidden while only one buffer is open
	auto_hide = 1,
	-- start the tabline after the neo-tree window
	sidebar_filetypes = {
		["neo-tree"] = { event = "BufWipeout" },
	},
})

-- Keymaps of LazyVim's bufferline spec, with barbar. <leader>bd / bo / bD / bb are in remap.lua.
local map = vim.keymap.set
map("n", "<leader>bp", "<cmd>BufferPin<cr>", { desc = "Toggle Pin" })
map("n", "<leader>bP", "<cmd>BufferCloseAllButPinned<cr>", { desc = "Delete Non-Pinned Buffers" })
map("n", "<leader>br", "<cmd>BufferCloseBuffersRight<cr>", { desc = "Delete Buffers to the Right" })
map("n", "<leader>bl", "<cmd>BufferCloseBuffersLeft<cr>", { desc = "Delete Buffers to the Left" })
map("n", "<S-h>", "<cmd>BufferPrevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>BufferNext<cr>", { desc = "Next Buffer" })
map("n", "[b", "<cmd>BufferPrevious<cr>", { desc = "Prev Buffer" })
map("n", "]b", "<cmd>BufferNext<cr>", { desc = "Next Buffer" })
map("n", "[B", "<cmd>BufferMovePrevious<cr>", { desc = "Move Buffer Prev" })
map("n", "]B", "<cmd>BufferMoveNext<cr>", { desc = "Move Buffer Next" })
-- not in LazyVim: pick a buffer by letter
map("n", "<leader>bj", "<cmd>BufferPick<cr>", { desc = "Pick Buffer" })
