-- Keymaps of LazyVim's gitsigns spec: ]h [h hunks, <leader>gh* hunk actions, ih text object
require("gitsigns").setup({
	on_attach = function(buffer)
		local gs = package.loaded.gitsigns

		local function map(mode, l, r, desc)
			vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })
		end

		-- stylua: ignore start
		map("n", "]h", function()
			if vim.wo.diff then
				vim.cmd.normal({ "]c", bang = true })
			else
				gs.nav_hunk("next")
			end
		end, "Next Hunk")
		map("n", "[h", function()
			if vim.wo.diff then
				vim.cmd.normal({ "[c", bang = true })
			else
				gs.nav_hunk("prev")
			end
		end, "Prev Hunk")
		map("n", "]H", function() gs.nav_hunk("last") end, "Last Hunk")
		map("n", "[H", function() gs.nav_hunk("first") end, "First Hunk")
		map({ "n", "x" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
		map({ "n", "x" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
		map("n", "<leader>ghS", gs.stage_buffer, "Stage Buffer")
		map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo Stage Hunk")
		map("n", "<leader>ghR", gs.reset_buffer, "Reset Buffer")
		map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview Hunk Inline")
		map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame Line")
		map("n", "<leader>ghB", function() gs.blame() end, "Blame Buffer")
		map("n", "<leader>ghd", gs.diffthis, "Diff This")
		map("n", "<leader>ghD", function() gs.diffthis("~") end, "Diff This ~")
		map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")
		-- stylua: ignore end

		-- toggles: git signs (LazyVim), current line blame (not in LazyVim)
		Snacks.toggle({
			name = "Git Signs",
			get = function()
				return require("gitsigns.config").config.signcolumn
			end,
			set = function(state)
				require("gitsigns").toggle_signs(state)
			end,
		}):map("<leader>uG")
		Snacks.toggle({
			name = "Line Blame",
			get = function()
				return require("gitsigns.config").config.current_line_blame
			end,
			set = function(state)
				require("gitsigns").toggle_current_line_blame(state)
			end,
		}):map("<leader>uB")
	end,
})

-- <leader>gb: blame line (LazyVim)
vim.keymap.set("n", "<leader>gb", function()
	require("gitsigns").blame_line({ full = true })
end, { desc = "Git Blame Line" })
