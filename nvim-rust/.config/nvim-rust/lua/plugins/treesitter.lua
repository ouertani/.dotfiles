-- nvim-treesitter `main` branch (the `master` branch is archived and does not support recent neovim).
-- Requires the `tree-sitter` CLI to install parsers.
local parsers = {
	"angular",
	"bash",
	"c",
	"css",
	"csv",
	"dart",
	"diff",
	"elixir",
	"elm",
	"erlang",
	"gitcommit",
	"go",
	"groovy",
	"graphql",
	"html",
	"java",
	"javascript",
	"jsdoc",
	"json",
	"kotlin",
	"lua",
	"make",
	"prisma",
	"regex",
	"rust",
	"scss",
	"toml",
	"tsx",
	"typescript",
	"vimdoc",
	"yaml",
	"zig",
	"xml",
	"markdown",
	"markdown_inline",
}

require("nvim-treesitter").install(parsers)

-- no dedicated mdx parser: highlight .mdx files with the markdown parser
vim.filetype.add({ extension = { mdx = "mdx" } })
vim.treesitter.language.register("markdown", "mdx")

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserTreesitter", {}),
	callback = function(ev)
		-- no-op if no parser is available for this filetype
		if not pcall(vim.treesitter.start, ev.buf) then
			return
		end
		vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		-- treesitter folding (window-local options, set on the window showing the buffer)
		vim.wo[0][0].foldmethod = "expr"
		vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
		-- keep regex highlighting along treesitter for markdown
		if ev.match == "markdown" or ev.match == "mdx" then
			vim.bo[ev.buf].syntax = "on"
		end
	end,
})
