-- Completion engine. Replaces nvim-cmp (+ cmp-nvim-lsp / cmp-buffer / cmp-path / cmp-cmdline)
-- and nvim-snippets: blink has its own lsp, path, buffer, snippets and cmdline sources.

-- Push completions coming from test libraries after the others (e.g. `describe` from vitest
-- before jest's). Returns nil when both items are on the same side, so the next sort decides.
local test_libs = { "vitest", "jest", "mocha", "chai" }
local function is_test_item(item)
	local desc = (item.labelDetails and item.labelDetails.description) or item.detail or ""
	for _, lib in ipairs(test_libs) do
		if desc:find(lib, 1, true) then
			return true
		end
	end
	return false
end
local function deprioritize_test_imports(a, b)
	local test_a, test_b = is_test_item(a), is_test_item(b)
	if test_a ~= test_b then
		return not test_a
	end
end

---@module 'blink.cmp'
---@type blink.cmp.Config
local opts = {
	keymap = {
		-- <CR> accepts, <Tab>/<S-Tab> jump in snippets, <C-n>/<C-p> select,
		-- <C-Space> opens, <C-e> closes, <C-b>/<C-f> scroll docs, <C-k> signature
		preset = "enter",
		["<C-d>"] = { "scroll_documentation_up", "fallback" },
	},
	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 300 },
	},
	-- your own snippets: VSCode-style JSON in ~/.config/nvim/snippets/ (default search path)
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	fuzzy = {
		implementation = "prefer_rust_with_warning",
		sorts = { deprioritize_test_imports, "score", "sort_text" },
	},
	cmdline = {
		-- show the menu while typing, like the old cmp-cmdline setup
		completion = { menu = { auto_show = true } },
	},
}

require("blink.cmp").setup(opts)
