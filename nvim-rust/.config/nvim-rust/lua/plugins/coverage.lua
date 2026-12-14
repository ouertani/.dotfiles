require("coverage").setup({
	auto_reload = true,
})

vim.keymap.set("n", "<leader>rc", function()
	local coverage = require("coverage")
	-- the first press loads the report and shows the signs, then it toggles them
	if vim.g.coverage_loaded then
		coverage.toggle()
	else
		coverage.load(true)
		vim.g.coverage_loaded = true
	end
end, { desc = "Toggle coverage" })
vim.keymap.set("n", "<leader>rC", function()
	require("coverage").summary()
end, { desc = "Coverage summary" })
