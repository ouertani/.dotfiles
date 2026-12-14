require("barbar").setup({
	animation = false,
})

vim.keymap.set("n", "<leader>bp", "<cmd>BufferPick<cr>", { desc = "Pick buffer" })
vim.keymap.set("n", "<leader>bc", "<cmd>BufferClose<cr>", { desc = "Close buffer" })
vim.keymap.set("n", "<leader>bo", "<cmd>BufferCloseAllButCurrentOrPinned<cr>", { desc = "Close other buffers" })
vim.keymap.set("n", "<leader>bP", "<cmd>BufferPin<cr>", { desc = "Pin / unpin buffer" })
