-- Default config for all LSP servers.
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities({}, false),
})

-- Server-specific config
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = {
				globals = { "vim", "it", "describe", "before_each", "after_each" },
			},
			workspace = {
				library = { vim.env.VIMRUNTIME },
			},
			telemetry = { enable = false },
		},
	},
})

vim.lsp.config("yamlls", {
	settings = {
		yaml = {
			format = {
				enable = true,
				singleQuote = true,
			},
			validate = true,
			hover = true,
			completion = true,
			schemaStore = {
				-- You must disable built-in schemaStore support if you want to use
				-- this plugin and its advanced options like `ignore`.
				enable = false,
				-- Avoid TypeError: Cannot read properties of undefined (reading 'length')
				url = "",
			},
			schemas = require("schemastore").yaml.schemas(),
		},
	},
})

vim.lsp.config("jsonls", {
	settings = {
		json = {
			schemas = require("schemastore").json.schemas(),
			validate = { enable = true },
		},
	},
})

-- The eslint LSP is the only ESLint source (nvim-lint only runs oxlint for js/ts).
-- Run ESLint from the project root (workspace folder) instead of the nearest package.json
-- ("auto"): in monorepos, a root flat config with paths like `projects/x/tsconfig.json`
-- otherwise fails with "Parsing error: Cannot read file".
vim.lsp.config("eslint", {
	settings = {
		workingDirectory = { mode = "location" },
	},
})

-- rust_analyzer is set up by rustaceanvim (rustaceanvim.lua), not here.

require("mason").setup()

-- Non-LSP tools (mason-lspconfig only handles servers): linters used by nvim-lint (lint.lua)
-- and formatters used by conform (conform.lua).
-- Installed in the background on startup when missing.
local mason_tools = { "shellcheck", "jsonlint", "yamllint", "ansible-lint", "markdownlint", "stylua", "prettierd" }
local registry = require("mason-registry")
registry.refresh(function()
	for _, name in ipairs(mason_tools) do
		local ok, pkg = pcall(registry.get_package, name)
		if ok and not pkg:is_installed() and not pkg:is_installing() then
			pkg:install()
		end
	end
end)
require("mason-lspconfig").setup({
	ensure_installed = {
		"eslint",
		"jsonls",
		"lua_ls",
		"ltex_plus",
		"rust_analyzer",
		"yamlls",
		"zls",
	},
	-- calls vim.lsp.enable() for all installed servers, except rust_analyzer: rustaceanvim
	-- starts it itself, enabling it here too would attach two clients
	automatic_enable = { exclude = { "rust_analyzer" } },
})
-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
vim.keymap.set("n", "[d", function()
	vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Go to previous diagnostic" })
vim.keymap.set("n", "]d", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Go to next diagnostic" })

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		-- Only the mappings without a built-in default are defined here.
		-- See `:help lsp-defaults`.
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buffer = ev.buf, desc = "Go to declaration" })
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf, desc = "Go to definition" })
		vim.keymap.set(
			"n",
			"<leader>cwa",
			vim.lsp.buf.add_workspace_folder,
			{ buffer = ev.buf, desc = "Add workspace folder" }
		)
		vim.keymap.set(
			"n",
			"<leader>cwr",
			vim.lsp.buf.remove_workspace_folder,
			{ buffer = ev.buf, desc = "Remove workspace folder" }
		)
		vim.keymap.set("n", "<leader>cwl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, { buffer = ev.buf, desc = "List workspace folders" })
	end,
})
