-- Statusline laid out like LazyVim's: one global statusline (laststatus=3), hidden on the
-- dashboard, with the default lualine separators.
vim.o.laststatus = 3

-- Running progress messages (`:help progress-message`, e.g. the LSP ones from lspconfig.lua):
-- the ui2 msg window drops them after the 'messagesopt' timeout (4s) even while the job is still
-- running (a long "cargo clippy", or one waiting on the cargo build lock), so the statusline keeps
-- the latest one visible until it ends.
local running = {} ---@type table<any, vim.event.progress.data>
local last_id
vim.api.nvim_create_autocmd("Progress", {
	group = vim.api.nvim_create_augroup("UserProgressStatus", {}),
	callback = function(ev)
		local data = ev.data
		if not data or data.id == nil then
			return
		end
		if data.status == "running" then
			running[data.id] = data
			last_id = data.id
		else
			running[data.id] = nil
			if last_id == data.id then
				last_id = next(running)
			end
		end
		vim.cmd.redrawstatus()
	end,
})
local function progress_status()
	local data = last_id ~= nil and running[last_id]
	if not data then
		return ""
	end
	local text = vim.trim(table.concat(data.text or {}))
	local parts = { data.title, data.percent and (data.percent .. "%") or nil, text ~= "" and text or nil }
	local s = table.concat(vim.tbl_filter(function(p)
		return p and p ~= ""
	end, parts), " ")
	local extra = vim.tbl_count(running) - 1
	return "󰔟 " .. s .. (extra > 0 and (" (+%d)"):format(extra) or "")
end

require("lualine").setup({
	options = {
		-- follows the current colorscheme (<leader>uC)
		theme = "auto",
		globalstatus = true,
		disabled_filetypes = { statusline = { "snacks_dashboard" } },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = {
			{
				"diagnostics",
				symbols = { error = " ", warn = " ", info = " ", hint = " " },
			},
			{ "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
			{ "filename", path = 3, symbols = { modified = " ●", readonly = " 󰌾", unnamed = "" } },
		},
		lualine_x = {
			{ progress_status, fmt = function(s)
				s = vim.fn.strcharlen(s) > 60 and vim.fn.strcharpart(s, 0, 59) .. "…" or s
				return (s:gsub("%%", "%%%%")) -- literal % in the statusline
			end },
			{
				"diff",
				symbols = { added = " ", modified = " ", removed = " " },
				source = function()
					local gitsigns = vim.b.gitsigns_status_dict
					if gitsigns then
						return { added = gitsigns.added, modified = gitsigns.changed, removed = gitsigns.removed }
					end
				end,
			},
		},
		lualine_y = {
			{ "progress", separator = " ", padding = { left = 1, right = 0 } },
			{ "location", padding = { left = 0, right = 1 } },
		},
		lualine_z = {
			function()
				return " " .. os.date("%R")
			end,
		},
	},
	-- neo-tree, trouble, quickfix... get their own short statusline in place of the file one
	extensions = { "neo-tree", "trouble", "quickfix", "nvim-dap-ui", "man" },
})
