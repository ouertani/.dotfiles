-- Blood is unknown to Neovim's runtime: comments (gc) and the 4 spaces used by its own sources
vim.bo.commentstring = "// %s"
vim.bo.comments = ":///,://"
vim.bo.shiftwidth = 4
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.expandtab = true
