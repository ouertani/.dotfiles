-- display keys for streaming
require("showkeys").setup({
	position = "top-center",
	excluded_modes = { "i" },
	show_count = true,
	timeout = 1,
	maxkeys = 5,
})

vim.keymap.set("n", "<leader>uk", "<cmd>ShowkeysToggle<cr>", { desc = "Showkeys" })
