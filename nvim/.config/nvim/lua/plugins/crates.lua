-- Cargo.toml, like LazyVim's rust extra: crates.nvim shows the latest version of each crate
-- (virtual text) and runs an in-process LSP server in Cargo.toml buffers, so crate names,
-- versions and features complete through blink.cmp, K shows the crate popup and <leader>ca
-- offers its actions (upgrade, update, open docs / crates.io...). The taplo server (installed by
-- mason, see lspconfig.lua) adds TOML validation and formatting.
require("crates").setup({
	completion = {
		crates = { enabled = true },
	},
	lsp = {
		enabled = true,
		actions = true,
		completion = true,
		hover = true,
	},
})
