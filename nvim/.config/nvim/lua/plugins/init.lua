-- various plugins

-- vscode-like breadcrumbs (telescope-fzf-native gives it fuzzy finder support); configures itself
-- pretty markdown render
require("render-markdown").setup({})

-- file icons (neo-tree, bufferline, telescope...): Blood is not in nvim-web-devicons yet, use a
-- drop in the color of its logo
local devicons = require("nvim-web-devicons")
devicons.set_icon({
	blood = { icon = "", color = "#dc1f3a", cterm_color = "161", name = "Blood" },
})
devicons.set_icon_by_filetype({ blood = "blood" })
