-- snacks.nvim: start screen laid out like LazyVim's, and "words" (LSP references). Its other
-- modules used here (terminal, lazygit, toggle, bufdelete, rename, gitbrowse, zen) need no setup,
-- see remap.lua. Dashboard pickers go through telescope.

-- every line has the same width (trailing spaces), so the lines stay aligned when centered
local header = [[
   _____ ___         
  / ___// (_)___ ___ 
  \__ \/ / / __ `__ \
 ___/ / / / / / / / /
/____/_/_/_/ /_/ /_/ ]]

-- Like LazyVim's "startup" section, which only works with lazy.nvim
local function startup()
	local plugins = vim.pack.get()
	local active = #vim.tbl_filter(function(p)
		return p.active
	end, plugins)
	-- v:starttime (0.13): process start, in nanoseconds since the UNIX epoch
	local now = vim.uv.clock_gettime("realtime")
	local ms = math.floor(((now.sec * 1e9 + now.nsec) - vim.v.starttime) / 1e4 + 0.5) / 100
	local v = vim.version()
	return {
		align = "center",
		text = {
			{ ("⚡ Neovim v%d.%d.%d loaded "):format(v.major, v.minor, v.patch), hl = "footer" },
			{ ("%d/%d"):format(active, #plugins), hl = "special" },
			{ " plugins in ", hl = "footer" },
			{ ms .. "ms", hl = "special" },
		},
	}
end

require("snacks").setup({
	-- highlight the references of the word under the cursor, ]] / [[ jump between them
	words = { enabled = true },
	dashboard = {
		enabled = true,
		preset = {
			header = header,
			-- stylua: ignore
			keys = {
				{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
				{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
				{ icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
				{ icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
				{ icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
				{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
				{ icon = "⇆ ", key = "d", desc = "Diff View", action = ":DiffviewOpen" },
				{ icon = " ", key = "m", desc = "Mason", action = ":Mason" },
				{ icon = "󰒲 ", key = "u", desc = "Update plugins", action = ":packupdate" },
				{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
			},
		},
		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
			startup,
		},
	},
})

-- `nvim <dir>` (see init.lua): open the dashboard in the empty buffer that replaced the directory
if vim.g.dashboard_on_start then
	vim.api.nvim_create_autocmd("UIEnter", {
		once = true,
		callback = function()
			Snacks.dashboard.open({ buf = vim.api.nvim_get_current_buf(), win = vim.api.nvim_get_current_win() })
		end,
	})
end
