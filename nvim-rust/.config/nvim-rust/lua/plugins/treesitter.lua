-- nvim-treesitter `main` branch (the `master` branch is archived and does not support recent neovim).
-- Requires the `tree-sitter` CLI to install parsers.
local parsers = {
	"bash",
	"c",
	"css",
	"csv",
	"diff",
	"gitcommit",
	"helm",
	"graphql",
	"html",
	"javascript",
	"jsdoc",
	"json",
	"lua",
	"make",
	"regex",
	"rust",
	"scss",
	"toml",
	"tsx",
	"typescript",
	"vimdoc",
	"yaml",
	"xml",
	"markdown",
	"markdown_inline",
}

require("nvim-treesitter").install(parsers)

-- Helm charts (LazyVim's lang.helm extra uses vim-helm for this): yaml files in a chart's
-- templates/ directory, its .tpl helpers and helmfiles
local function helm_template(path)
	if vim.fs.root(path, "Chart.yaml") then
		return "helm"
	end
end
vim.filetype.add({
	pattern = {
		[".*/templates/.*%.ya?ml"] = helm_template,
		[".*/templates/.*%.tpl"] = helm_template,
		["helmfile.*%.ya?ml"] = "helm",
	},
})

-- no dedicated mdx parser: highlight .mdx files with the markdown parser
vim.filetype.add({ extension = { mdx = "mdx" } })
vim.treesitter.language.register("markdown", "mdx")

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserTreesitter", {}),
	-- nested: setting 'syntax' below must trigger the Syntax event that loads the syntax file
	nested = true,
	callback = function(ev)
		-- no-op if no parser is available for this filetype
		if not pcall(vim.treesitter.start, ev.buf) then
			return
		end
		-- 0.13: expr options take Lua functions (called without arguments, line in v:lnum)
		vim.bo[ev.buf].indentexpr = require("nvim-treesitter").indentexpr
		-- treesitter folding (window-local options, set on the window showing the buffer)
		vim.wo[0][0].foldmethod = "expr"
		vim.wo[0][0].foldexpr = vim.treesitter.foldexpr
		-- keep regex highlighting along treesitter for markdown
		if ev.match == "markdown" or ev.match == "mdx" then
			-- the name of the syntax file to load ("on" would look for a syntax/on.vim)
			vim.bo[ev.buf].syntax = "markdown"
		end
	end,
})
