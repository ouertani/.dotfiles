local lint = require("lint")

-- js/ts linters are resolved per project, see js_linters()
local js_fts = {
	javascript = true,
	typescript = true,
	javascriptreact = true,
	typescriptreact = true,
}

-- eslint is not run here: the eslint LSP (lspconfig.lua) reports the same diagnostics and
-- provides the code actions. Only oxlint, when the project has a config for it.
local oxlint_files = { ".oxlintrc.json", "oxlint.config.ts" }

local function js_linters(bufnr)
	if vim.fs.root(bufnr, oxlint_files) then
		return { "oxlint" }
	end
	return {}
end

lint.linters_by_ft = {
	sh = { "shellcheck" },
	bash = { "shellcheck" },
	zsh = { "shellcheck" },
	markdown = { "markdownlint" },
	json = { "jsonlint" },
	yaml = { "yamllint" },
	ansible = { "ansible_lint" },
}

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
	group = vim.api.nvim_create_augroup("nvim-lint", {}),
	callback = function(args)
		if js_fts[vim.bo[args.buf].filetype] then
			lint.try_lint(js_linters(args.buf))
		else
			lint.try_lint()
		end
	end,
})
