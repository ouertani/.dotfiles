-- nvim-treesitter `main` branch (the `master` branch is archived and does not support recent neovim).
-- Requires the `tree-sitter` CLI to install parsers.
local parsers = {
	"bash",
	"blood",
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

-- Blood (https://blood-lang.org) is not in nvim-treesitter's list: use the official grammar.
-- Must be registered before install(). Its queries target Zed, so they are not installed: the ones
-- for Neovim are in queries/blood.
vim.filetype.add({ extension = { blood = "blood" } })
vim.api.nvim_create_autocmd("User", {
	group = vim.api.nvim_create_augroup("UserTreesitterParsers", {}),
	pattern = "TSUpdate",
	callback = function()
		require("nvim-treesitter.parsers").blood = {
			install_info = {
				url = "https://github.com/anomalyco/tree-sitter-blood",
			},
		}
	end,
})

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

-- yaml sub-filetypes listed by yamlls, helm_ls and docker_compose_language_service (as in
-- LazyVim): without them :checkhealth vim.lsp warns about unknown filetypes. They stay yaml for
-- treesitter; conform and nvim-lint split dotted filetypes, so the yaml tools still run.
local function helm_values(path)
	if vim.fs.root(path, "Chart.yaml") then
		return "yaml.helm-values"
	end
end
vim.filetype.add({
	-- a filetype only returned by a function is "unknown" to :checkhealth vim.lsp: this static
	-- extension (unused in practice) declares yaml.helm-values
	extension = { ["helm-values"] = "yaml.helm-values" },
	filename = {
		["docker-compose.yml"] = "yaml.docker-compose",
		["docker-compose.yaml"] = "yaml.docker-compose",
		["compose.yml"] = "yaml.docker-compose",
		["compose.yaml"] = "yaml.docker-compose",
		[".gitlab-ci.yml"] = "yaml.gitlab",
		[".gitlab-ci.yaml"] = "yaml.gitlab",
	},
	pattern = {
		[".*/values.*%.ya?ml"] = helm_values,
	},
})
vim.treesitter.language.register("yaml", { "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" })

-- no dedicated mdx parser: highlight .mdx files with the markdown parser
vim.filetype.add({ extension = { mdx = "mdx" } })
vim.treesitter.language.register("markdown", "mdx")

-- Treesitter folding: window-local options, set on the windows that show the buffer (not the
-- current window, which may show another buffer when a file is loaded in the background)
local function set_folds(buf)
	for _, win in ipairs(vim.fn.win_findbuf(buf)) do
		vim.wo[win][0].foldmethod = "expr"
		vim.wo[win][0].foldexpr = vim.treesitter.foldexpr
	end
end

local group = vim.api.nvim_create_augroup("UserTreesitter", {})

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	-- nested: setting 'syntax' below must trigger the Syntax event that loads the syntax file
	nested = true,
	callback = function(ev)
		-- no-op if no parser is available for this filetype
		if not pcall(vim.treesitter.start, ev.buf) then
			return
		end
		-- 0.13: expr options take Lua functions (called without arguments, line in v:lnum)
		-- Blood has its own (indent/blood.lua), which also works in unfinished code
		if ev.match ~= "blood" then
			vim.bo[ev.buf].indentexpr = require("nvim-treesitter").indentexpr
		end
		set_folds(ev.buf)
		-- keep regex highlighting along treesitter for markdown
		if ev.match == "markdown" or ev.match == "mdx" then
			-- the name of the syntax file to load ("on" would look for a syntax/on.vim)
			vim.bo[ev.buf].syntax = "markdown"
		end
	end,
})

-- Jump between functions, classes and arguments, like LazyVim (nvim-treesitter-textobjects):
-- ]f [f / ]F [F function start / end, ]c [c / ]C [C class, ]a [a / ]A [A argument. In diff mode,
-- ]c [c keep their meaning (next / previous change). The text objects (af, if...) are mini.ai's.
require("nvim-treesitter-textobjects").setup({ move = { set_jumps = true } })

local moves = {
	goto_next_start = { ["]f"] = "@function.outer", ["]c"] = "@class.outer", ["]a"] = "@parameter.inner" },
	goto_next_end = { ["]F"] = "@function.outer", ["]C"] = "@class.outer", ["]A"] = "@parameter.inner" },
	goto_previous_start = { ["[f"] = "@function.outer", ["[c"] = "@class.outer", ["[a"] = "@parameter.inner" },
	goto_previous_end = { ["[F"] = "@function.outer", ["[C"] = "@class.outer", ["[A"] = "@parameter.inner" },
}

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	callback = function(ev)
		local lang = vim.treesitter.language.get_lang(ev.match)
		if not lang or not pcall(vim.treesitter.query.get, lang, "textobjects") then
			return
		end
		if not vim.treesitter.query.get(lang, "textobjects") then
			return
		end
		for method, keys in pairs(moves) do
			for key, query in pairs(keys) do
				local name = query:gsub("@", ""):gsub("%..*", "")
				name = name:sub(1, 1):upper() .. name:sub(2)
				local where = method:match("next") and "Next" or "Prev"
				local edge = method:match("start") and "Start" or "End"
				vim.keymap.set({ "n", "x", "o" }, key, function()
					if vim.wo.diff and key:find("[cC]") then
						return vim.cmd("normal! " .. key)
					end
					require("nvim-treesitter-textobjects.move")[method](query, "textobjects")
				end, { buffer = ev.buf, desc = ("%s %s %s"):format(where, name, edge), silent = true })
			end
		end
	end,
})

-- buffers shown in a window after their FileType event (loaded in the background, or a new split)
vim.api.nvim_create_autocmd("BufWinEnter", {
	group = group,
	callback = function(ev)
		if vim.treesitter.highlighter.active[ev.buf] then
			set_folds(ev.buf)
		end
	end,
})
