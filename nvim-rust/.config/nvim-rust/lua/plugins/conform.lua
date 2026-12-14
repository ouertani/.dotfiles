-- Filetypes formatted on demand only (<leader>cf), never on save.
local formatting_on_demand = { "markdown" }

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		-- You can customize some of the format options for the filetype (:help conform.format)
		rust = {
			"rustfmt",
			lsp_format = "fallback",
		},
		-- Conform will run the first available formatter
		javascript = {
			"prettierd",
			"prettier",
			stop_after_first = true,
		},
		typescript = {
			"prettierd",
			"prettier",
			stop_after_first = true,
		},
		javascriptreact = { "prettierd", "prettier", stop_after_first = true },
		typescriptreact = { "prettierd", "prettier", stop_after_first = true },
		html = {
			"prettierd",
			"prettier",
			stop_after_first = true,
		},
		css = { "prettierd", "prettier", stop_after_first = true },
		scss = { "prettierd", "prettier", stop_after_first = true },
		yaml = { "prettierd", "prettier", stop_after_first = true },
		json = { "prettierd", "prettier", stop_after_first = true },
		markdown = { "prettierd", "prettier", stop_after_first = true },
	},
	format_on_save = function(bufnr)
		if vim.tbl_contains(formatting_on_demand, vim.bo[bufnr].filetype) then
			return
		end
		-- <leader>uf / <leader>uF (LazyVim): vim.g.autoformat, overridden by vim.b.autoformat
		local enabled = vim.b[bufnr].autoformat
		if enabled == nil then
			enabled = vim.g.autoformat ~= false
		end
		if not enabled then
			return
		end
		return { timeout_ms = 500, lsp_format = "fallback" }
	end,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	require("conform").format({
		async = true,
	}, function(err)
		if not err then
			-- leave visual mode after formatting
			local mode = vim.api.nvim_get_mode().mode
			if vim.startswith(string.lower(mode), "v") then
				vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", true)
			end
		end
	end)
end, {
	desc = "Format code",
})

vim.keymap.set({ "n", "x" }, "<leader>cF", function()
	require("conform").format({ formatters = { "injected" }, timeout_ms = 3000 })
end, { desc = "Format Injected Langs" })

-- autoformat on save toggles, like LazyVim
Snacks.toggle({
	name = "Auto Format (Global)",
	get = function()
		return vim.g.autoformat ~= false
	end,
	set = function(state)
		vim.g.autoformat = state
		vim.b.autoformat = nil
	end,
}):map("<leader>uf")
Snacks.toggle({
	name = "Auto Format (Buffer)",
	get = function()
		if vim.b.autoformat ~= nil then
			return vim.b.autoformat
		end
		return vim.g.autoformat ~= false
	end,
	set = function(state)
		vim.b.autoformat = state
	end,
}):map("<leader>uF")
