-- Surround keys of LazyVim's leap extra (gz*, since leap uses s): gza add (normal / visual),
-- gzd delete, gzr replace. Insert mode keeps <C-g>s / <C-g>S.
vim.g.nvim_surround_no_normal_mappings = true
vim.g.nvim_surround_no_visual_mappings = true

require("nvim-surround").setup({})

local map = vim.keymap.set
map("n", "gza", "<Plug>(nvim-surround-normal)", { desc = "Add Surrounding" })
map("x", "gza", "<Plug>(nvim-surround-visual)", { desc = "Add Surrounding" })
map("n", "gzd", "<Plug>(nvim-surround-delete)", { desc = "Delete Surrounding" })
map("n", "gzr", "<Plug>(nvim-surround-change)", { desc = "Replace Surrounding" })
-- wrap the inner word in double quotes (from the LazyVim config, where it was gss)
map("n", "gzs", 'gzaiw"', { remap = true, desc = "Surround Word with Quotes" })
-- wrap the WORD under the cursor (up to the spaces, e.g. foo.bar(x)) in double quotes
map("n", "gzz", 'gzaiW"', { remap = true, desc = "Surround WORD with Quotes" })
