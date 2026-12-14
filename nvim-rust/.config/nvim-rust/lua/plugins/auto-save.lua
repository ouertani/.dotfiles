-- Auto-save, set up like the LazyVim config: saves 2s after leaving insert mode / changing text
-- (waiting while in visual mode), and right away when leaving the buffer (switching buffers,
-- opening a picker...) or Neovim. Only real files: not unnamed buffers or special buffers.
-- Saving also formats (conform format_on_save, <leader>uf to turn it off). :ASToggle turns
-- auto-save off.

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

require("auto-save").setup({
	enabled = true,
	trigger_events = { -- See :h events
		immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
		defer_save = {
			"InsertLeave",
			"TextChanged",
			{ "User", pattern = "VisualLeave" },
		},
		cancel_deferred_save = {
			"InsertEnter",
			{ "User", pattern = "VisualEnter" },
		},
	},
	condition = function(buf)
		-- a named, normal, modifiable buffer (else the write fails and "AutoSaved" is still shown)
		return vim.fn.mode() ~= "i"
			and vim.api.nvim_buf_get_name(buf) ~= ""
			and vim.bo[buf].buftype == ""
			and vim.bo[buf].modifiable
	end,
	write_all_buffers = false,
	noautocmd = false,
	lockmarks = false,
	debounce_delay = 2000,
	debug = false,
})
