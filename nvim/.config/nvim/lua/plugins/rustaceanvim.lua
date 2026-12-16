-- Rust: rustaceanvim starts and configures rust-analyzer (installed by mason, see lspconfig.lua)
-- and adds :RustLsp (runnables, expandMacro, explainError, ...), debugging through codelldb and
-- a neotest adapter (neotest.lua). It is a filetype plugin: no setup() call.
vim.g.rustaceanvim = function()
	return {
		server = {
			-- LazyVim's rust extra: Rust code actions and debuggables replace <leader>cR / <leader>dr
			on_attach = function(_, bufnr)
				vim.keymap.set("n", "<leader>cR", function()
					vim.cmd.RustLsp("codeAction")
				end, { desc = "Code Action", buffer = bufnr })
				vim.keymap.set("n", "<leader>dr", function()
					vim.cmd.RustLsp("debuggables")
				end, { desc = "Rust Debuggables", buffer = bufnr })
				-- not in LazyVim: details of the diagnostic under the cursor
				vim.keymap.set("n", "<leader>ce", function()
					vim.cmd.RustLsp({ "explainError", "current" })
				end, { desc = "Explain Error (rustc)", buffer = bufnr })
				vim.keymap.set("n", "<leader>cD", function()
					vim.cmd.RustLsp({ "renderDiagnostic", "current" })
				end, { desc = "Render Diagnostic (as cargo)", buffer = bufnr })
				vim.keymap.set("n", "<leader>cx", function()
					vim.cmd.RustLsp("relatedDiagnostics")
				end, { desc = "Related Diagnostics", buffer = bufnr })
			end,
			capabilities = require("blink.cmp").get_lsp_capabilities({}, false),
			default_settings = {
				["rust-analyzer"] = {
					-- clippy on save, with the lints of the project itself ([lints] / [workspace.lints]
					-- in Cargo.toml, clippy.toml): no extra lint groups forced from here
					check = {
						command = "clippy",
					},
				},
			},
		},
	}
end
