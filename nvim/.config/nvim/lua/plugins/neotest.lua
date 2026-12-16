require("neotest").setup({
	adapters = {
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
