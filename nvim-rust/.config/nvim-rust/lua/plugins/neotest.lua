require("neotest").setup({
	adapters = {
		require("neotest-jest")({
			jestCommand = "npx jest",
			-- The default lookup calls vim.fn.glob() inside an async task, which fails with
			-- E5560 ("must not be called in a fast event") when running a whole file.
			-- vim.fs.root / vim.uv are safe there.
			jestConfigFile = function(file_path)
				local names = { "jest.config.ts", "jest.config.js", "jest.config.mjs", "jest.config.cjs" }
				local root = vim.fs.root(file_path, names)
				if not root then
					return nil
				end
				for _, name in ipairs(names) do
					local config = root .. "/" .. name
					if vim.uv.fs_stat(config) then
						return config
					end
				end
			end,
		}),
		require("neotest-zig")({
			dap = {
				adapter = "codelldb",
			},
		}),
		require("neotest-vitest")({}),
		-- Rust tests through rust-analyzer runnables (neotest-rust is archived)
		require("rustaceanvim.neotest"),
	},
})

-- Keymaps of LazyVim's test extra (<leader>t)
local function map(lhs, rhs, desc)
	vim.keymap.set("n", lhs, rhs, { desc = desc })
end
local neotest = function()
	return require("neotest")
end
-- stylua: ignore start
map("<leader>tt", function() neotest().run.run(vim.fn.expand("%")) end, "Run File")
map("<leader>tT", function() neotest().run.run(vim.uv.cwd()) end, "Run All Test Files")
map("<leader>tr", function() neotest().run.run() end, "Run Nearest")
map("<leader>tl", function() neotest().run.run_last() end, "Run Last")
map("<leader>ts", function() neotest().summary.toggle() end, "Toggle Summary")
map("<leader>to", function() neotest().output.open({ enter = true, auto_close = true }) end, "Show Output")
map("<leader>tO", function() neotest().output_panel.toggle() end, "Toggle Output Panel")
map("<leader>tS", function() neotest().run.stop() end, "Stop")
map("<leader>tw", function() neotest().watch.toggle(vim.fn.expand("%")) end, "Toggle Watch")
map("<leader>td", function() neotest().run.run({ strategy = "dap" }) end, "Debug Nearest")
-- stylua: ignore end
