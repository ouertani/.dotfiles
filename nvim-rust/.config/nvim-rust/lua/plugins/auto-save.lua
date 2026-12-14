-- Auto-save, set up like the LazyVim config: saves 2s after leaving insert mode / changing text,
-- right away when leaving the buffer or Neovim, and waits while in visual mode or in a picker
-- prompt. Saving also formats (conform format_on_save). :ASToggle turns it off.

local group = vim.api.nvim_create_augroup("autosave", {})

vim.api.nvim_create_autocmd("User", {
	pattern = "AutoSaveWritePost",
	group = group,
	callback = function(opts)
		if opts.data.saved_buffer ~= nil then
			print("AutoSaved")
		end
	end,
})

-- User events for entering / leaving visual mode, used to delay the save
vim.api.nvim_create_autocmd("ModeChanged", {
	group = group,
	pattern = { "*:[vV\x16]*" },
	callback = function()
		vim.api.nvim_exec_autocmds("User", { pattern = "VisualEnter" })
	end,
})
vim.api.nvim_create_autocmd("ModeChanged", {
	group = group,
	pattern = { "[vV\x16]*:*" },
	callback = function()
		vim.api.nvim_exec_autocmds("User", { pattern = "VisualLeave" })
	end,
})

-- ... and for the telescope prompt (the LazyVim config did this for the snacks picker)
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = "TelescopePrompt",
	callback = function(ev)
		vim.api.nvim_exec_autocmds("User", { pattern = "TelescopePromptEnter" })
		vim.api.nvim_create_autocmd("BufLeave", {
			group = group,
			buffer = ev.buf,
			once = true,
			callback = function()
				vim.api.nvim_exec_autocmds("User", { pattern = "TelescopePromptLeave" })
			end,
		})
	end,
})

require("auto-save").setup({
	enabled = true,
	trigger_events = { -- See :h events
		immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
		defer_save = {
			"InsertLeave",
			"TextChanged",
			{ "User", pattern = "VisualLeave" },
			{ "User", pattern = "TelescopePromptLeave" },
		},
		cancel_deferred_save = {
			"InsertEnter",
			{ "User", pattern = "VisualEnter" },
			{ "User", pattern = "TelescopePromptEnter" },
		},
	},
	condition = function()
		return vim.fn.mode() ~= "i"
	end,
	write_all_buffers = false,
	noautocmd = false,
	lockmarks = false,
	debounce_delay = 2000,
	debug = false,
})
