-- Completion engine. Replaces nvim-cmp (+ cmp-nvim-lsp / cmp-buffer / cmp-path / cmp-cmdline)
-- and nvim-snippets: blink has its own lsp, path, buffer, snippets and cmdline sources.

---@module 'blink.cmp'
---@type blink.cmp.Config
local opts = {
	keymap = {
		-- <CR> accepts, <Tab>/<S-Tab> jump in snippets, <C-n>/<C-p> select,
		-- <C-Space> opens, <C-e> closes, <C-b>/<C-f> scroll docs, <C-k> signature
		preset = "enter",
		["<C-d>"] = { "scroll_documentation_down", "fallback" },
	},
	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 300 },
	},
	-- snippets: LSP ones and friendly-snippets
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	fuzzy = {
		implementation = "prefer_rust_with_warning",
	},
	cmdline = {
		-- show the menu while typing on the command line
		completion = { menu = { auto_show = true } },
	},
}

require("blink.cmp").setup(opts)
