local telescope = require("telescope")
telescope.setup({
	extensions = {
		["ui-select"] = {
			require("telescope.themes").get_dropdown({
				-- even more opts
			}),
		},
	},
	pickers = {},
})
telescope.load_extension("ui-select")
-- native sorter, skipped if the C library was not built
pcall(telescope.load_extension, "fzf")

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, {
	desc = "Find files",
})
vim.keymap.set("n", "<leader>ft", builtin.git_files, {
	desc = "Find git files",
})
vim.keymap.set("n", "<leader>fg", builtin.live_grep, {
	desc = "Live grep",
})
vim.keymap.set("n", "<leader>fb", builtin.buffers, {
	desc = "Buffers",
})
vim.keymap.set("n", "<leader>fh", builtin.help_tags, {
	desc = "Help tags",
})
vim.keymap.set("n", "<leader>fr", builtin.resume, {
	desc = "Resume last search",
})
vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "Keymaps" })
vim.keymap.set("n", "<leader>fw", builtin.grep_string, { desc = "Grep word under cursor" })
vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "Recent files" })
vim.keymap.set("n", "<leader>f/", builtin.current_buffer_fuzzy_find, { desc = "Search in buffer" })

-- git pickers (<leader>g group, next to diffview)
vim.keymap.set("n", "<leader>gs", builtin.git_status, { desc = "Git status" })
vim.keymap.set("n", "<leader>gb", builtin.git_branches, { desc = "Git branches" })
vim.keymap.set("n", "<leader>gc", builtin.git_commits, { desc = "Git commits" })
