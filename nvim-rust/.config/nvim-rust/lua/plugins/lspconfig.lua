-- Default config for all LSP servers: blink.cmp's completion capabilities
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
vim.keymap.set("n", "<leader>cm", "<cmd>Mason<cr>", { desc = "Mason" })

-- Non-LSP tools (mason-lspconfig only handles servers): linters used by nvim-lint (lint.lua)
-- and formatters used by conform (conform.lua).
-- Installed in the background on startup when missing.
local mason_tools = { "shellcheck", "jsonlint", "yamllint", "markdownlint", "stylua", "prettierd" }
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
		"helm_ls",
		"jsonls",
		"lua_ls",
		"ltex_plus",
		"rust_analyzer",
		"yamlls",
	},
	-- calls vim.lsp.enable() for all installed servers, except rust_analyzer: rustaceanvim
	-- starts it itself, enabling it here too would attach two clients
	automatic_enable = { exclude = { "rust_analyzer" } },
})
-- LSP keymaps, the same as LazyVim's (set when a server attaches). Diagnostic keys ([d ]d [e ]e
-- [w ]w <leader>cd) are in remap.lua. `gr` is "references" like in LazyVim, so the built-in gr*
-- mappings (grn, gra...) are replaced by <leader>cr, <leader>ca...
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		local builtin = require("telescope.builtin")
		local function map(mode, lhs, rhs, desc, opts)
			vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { buffer = ev.buf, desc = desc }, opts or {}))
		end

		map("n", "<leader>cl", "<cmd>checkhealth vim.lsp<cr>", "Lsp Info")
		map("n", "gd", function()
			builtin.lsp_definitions({ reuse_win = true })
		end, "Goto Definition")
		map("n", "gr", "<cmd>Telescope lsp_references<cr>", "References", { nowait = true })
		map("n", "gI", function()
			builtin.lsp_implementations({ reuse_win = true })
		end, "Goto Implementation")
		map("n", "gy", function()
			builtin.lsp_type_definitions({ reuse_win = true })
		end, "Goto T[y]pe Definition")
		map("n", "gD", vim.lsp.buf.declaration, "Goto Declaration")
		map("n", "K", function()
			vim.lsp.buf.hover()
		end, "Hover")
		map("n", "gK", function()
			vim.lsp.buf.signature_help()
		end, "Signature Help")
		map("i", "<c-k>", function()
			vim.lsp.buf.signature_help()
		end, "Signature Help")
		map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
		map({ "n", "x" }, "<leader>cc", vim.lsp.codelens.run, "Run Codelens")
		map("n", "<leader>cC", function()
			vim.lsp.codelens.enable(true, { bufnr = ev.buf })
		end, "Refresh & Display Codelens")
		map("n", "<leader>cR", function()
			Snacks.rename.rename_file()
		end, "Rename File")
		map("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
		map("n", "<leader>cA", function()
			vim.lsp.buf.code_action({ context = { only = { "source" }, diagnostics = {} } })
		end, "Source Action")
		-- jump between references of the word under the cursor (snacks words)
		map("n", "]]", function()
			Snacks.words.jump(vim.v.count1)
		end, "Next Reference")
		map("n", "[[", function()
			Snacks.words.jump(-vim.v.count1)
		end, "Prev Reference")
		map("n", "<a-n>", function()
			Snacks.words.jump(vim.v.count1, true)
		end, "Next Reference")
		map("n", "<a-p>", function()
			Snacks.words.jump(-vim.v.count1, true)
		end, "Prev Reference")
	end,
})

-- LSP progress (e.g. rust-analyzer "Indexing", "cargo clippy"): Neovim only fires LspProgress,
-- it shows nothing by itself. Turn each update into a progress message (`:help LspProgress`),
-- shown in the ui2 msg window (bottom right, see init.lua) and updated in place via its id.
vim.api.nvim_create_autocmd("LspProgress", {
	group = vim.api.nvim_create_augroup("UserLspProgress", {}),
	callback = function(ev)
		local value = ev.data.params.value
		if type(value) ~= "table" then
			return
		end
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		local title = value.title or ""
		if client then
			title = ("%s: %s"):format(client.name, title)
		end
		vim.api.nvim_echo({ { value.message or (value.kind == "end" and "done" or "") } }, false, {
			id = "lsp." .. ev.data.client_id .. "." .. tostring(ev.data.params.token),
			kind = "progress",
			source = "vim.lsp",
			title = title,
			status = value.kind ~= "end" and "running" or "success",
			percent = value.percentage,
		})
	end,
})
