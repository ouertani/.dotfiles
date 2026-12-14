-- Rust: rustaceanvim starts and configures rust-analyzer (installed by mason, see lspconfig.lua)
-- and adds :RustLsp (runnables, expandMacro, explainError, ...), debugging through codelldb and
-- a neotest adapter (neotest.lua). It is a filetype plugin: no setup() call.
vim.g.rustaceanvim = function()
	return {
		server = {
			capabilities = require("blink.cmp").get_lsp_capabilities({}, false),
			default_settings = {
				["rust-analyzer"] = {
					check = {
						command = "clippy",
						extraArgs = { "--", "-W", "clippy::pedantic" },
					},
				},
			},
		},
	}
end
