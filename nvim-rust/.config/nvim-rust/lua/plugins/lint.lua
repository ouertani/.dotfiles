local lint = require("lint")

lint.linters_by_ft = {
	sh = { "shellcheck" },
	bash = { "shellcheck" },
	zsh = { "shellcheck" },
	markdown = { "markdownlint" },
	json = { "jsonlint" },
	yaml = { "yamllint" },
}

vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
	group = vim.api.nvim_create_augroup("nvim-lint", {}),
	callback = function(args)
		lint.try_lint()
	end,
})
