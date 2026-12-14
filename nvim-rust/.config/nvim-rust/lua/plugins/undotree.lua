-- <leader>su: undo history, like LazyVim
vim.keymap.set("n", "<leader>su", vim.cmd.UndotreeToggle, { desc = "Undotree" })
