local custom_header = {
	[[    ____               _ _ __         ______                     __]],
	[[   / __ )___  ____    (_|_) /   ___  / ____/___  ____ __________/ /]],
	[[  / __  / _ \/ __ \  / / / /   / _ \/ / __/ __ \/ __ `/ ___/ __  / ]],
	[[ / /_/ /  __/ / / / / / / /___/  __/ /_/ / / / / /_/ / /  / /_/ /  ]],
	[[/_____/\___/_/ /_/_/ /_/_____/\___/\____/_/ /_/\__,_/_/   \__,_/   ]],
	[[                /___/                                              ]],
	[[ ]],
}

require("dashboard").setup({
	theme = "doom",
	config = {
		header = custom_header,
		week_header = {
			enable = false,
		},
		center = {
			{
				action = "Telescope find_files",
				desc = " Find File",
				icon = " ",
				key = "f",
			},
			{
				action = "ene | startinsert",
				desc = " New File",
				icon = " ",
				key = "n",
			},
			{
				action = "Telescope oldfiles",
				desc = " Recent Files",
				icon = " ",
				key = "r",
			},
			{
				action = "Telescope live_grep",
				desc = " Find Text",
				icon = " ",
				key = "g",
			},
			{
				action = "e ~/.config/nvim/ | cd %:p:h",
				desc = " Config",
				icon = " ",
				key = "c",
			},
			{
				action = 'lua require("persistence").load()',
				desc = " Restore Session",
				icon = " ",
				key = "s",
			},
			{
				action = "DiffviewOpen",
				desc = " Diff View",
				icon = "⇆ ",
				key = "d",
			},
			{
				action = "Mason",
				desc = " Mason",
				icon = " ",
				key = "m",
			},
			{
				action = "packupdate",
				desc = " Update plugins",
				icon = "󰒲 ",
				key = "u",
			},
			{
				action = function()
					vim.api.nvim_input("<cmd>qa<cr>")
				end,
				desc = " Quit",
				icon = " ",
				key = "q",
			},
		},
		footer = function()
			local plugins = vim.pack.get()
			local active = #vim.tbl_filter(function(p)
				return p.active
			end, plugins)
			-- v:starttime (0.13): process start, in nanoseconds since the UNIX epoch
			local now = vim.uv.clock_gettime("realtime")
			local ms = math.floor(((now.sec * 1e9 + now.nsec) - vim.v.starttime) / 1e4 + 0.5) / 100
			local version = vim.version()
			local nvim_version_info = "v" .. version.major .. "." .. version.minor .. "." .. version.patch
			return {
				("⚡ Neovim %s loaded %d/%d plugins in %sms"):format(nvim_version_info, active, #plugins, ms),
			}
		end,
		vertical_center = true,
	},
})
