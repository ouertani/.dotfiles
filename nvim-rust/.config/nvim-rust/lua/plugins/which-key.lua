vim.o.timeout = true
vim.o.timeoutlen = 300

require("which-key").setup({
	-- Labels only (no rhs): readable names for Neovim's built-in LSP mappings,
	-- whose own descriptions are raw function names like "vim.lsp.buf.rename()".
	spec = {
		-- <leader> groups
		{
			"<leader>b",
			group = "Buffers",
			-- lists open buffers as 0-9 entries in the popup
			expand = function()
				return require("which-key.extras").expand.buf()
			end,
		},
		{ "<leader>c", group = "Code", mode = { "n", "v" } },
		{ "<leader>cw", group = "LSP workspace folders" },
		{ "<leader>d", group = "Debug" },
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git" },
		{ "<leader>h", group = "Git hunks", mode = { "n", "v" } },
		{ "<leader>l", group = "Launch (terminal apps)" },
		-- no "white" in which-key colors: use the theme text color (Normal)
		{ "<leader>q", group = "Session / quit", icon = { icon = "", hl = "Normal" } },
		{ "<leader>r", group = "Run tests / coverage", icon = { icon = "󰙨", color = "green" } },
		{ "<leader>u", group = "Toggles" },
		-- all <C-w> window commands, with labels
		{ "<leader>w", proxy = "<c-w>", group = "Windows" },
		{ "<leader>x", group = "Trouble lists", icon = { icon = "󰝖", color = "purple" } },

		-- built-in LSP mappings
		{ "gr", group = "LSP" },
		{ "grn", desc = "Rename" },
		{ "gra", desc = "Code action", mode = { "n", "x" } },
		{ "grr", desc = "Go to references" },
		{ "gri", desc = "Go to implementation" },
		{ "grt", desc = "Go to type definition" },
		{ "grx", desc = "Run codelens" },
		{ "gO", desc = "Document symbols" },
		{ "K", desc = "Hover" },
	},
})
