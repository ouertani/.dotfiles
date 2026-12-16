-- Undo tree built into Neovim 0.12+ (optional package, replaces the mbbill/undotree plugin).
-- In the window, moving the cursor changes the undo state.
vim.cmd.packadd("nvim.undotree")

-- <leader>su: undo history, like LazyVim (opens, or closes when already open)
vim.keymap.set("n", "<leader>su", function()
	require("undotree").open()
end, { desc = "Undotree" })
