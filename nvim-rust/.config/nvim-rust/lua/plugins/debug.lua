local dap = require("dap")
local dapui = require("dapui")

require("mason-nvim-dap").setup({
	-- Makes a best effort to setup the various debuggers with
	-- reasonable debug configurations
	automatic_installation = true,

	-- You can provide additional configuration to the handlers,
	-- see mason-nvim-dap README for more information
	handlers = {},

	-- You'll need to check that you have the required things installed
	-- online, please don't ask me how to install them :)
	ensure_installed = {
		-- Rust / Zig (rustaceanvim, neotest-zig)
		"codelldb",
		-- JavaScript / TypeScript: Node.js and Chrome, and Firefox
		"js-debug-adapter",
		"firefox-debug-adapter",
	},
})

-- Dap UI setup
-- For more information, see |:help nvim-dap-ui|
dapui.setup({
	-- Set icons to characters that are more likely to work in every terminal.
	--    Feel free to remove or use ones that you like more! :)
	--    Don't feel like these are good choices.
	icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
	controls = {
		icons = {
			pause = "⏸",
			play = "▶",
			step_into = "⏎",
			step_over = "⏭",
			step_out = "⏮",
			step_back = "b",
			run_last = "▶▶",
			terminate = "⏹",
			disconnect = "⏏",
		},
	},
})

-- Change breakpoint icons
-- vim.api.nvim_set_hl(0, 'DapBreak', { fg = '#e51400' })
-- vim.api.nvim_set_hl(0, 'DapStop', { fg = '#ffcc00' })
-- local breakpoint_icons = vim.g.have_nerd_font
--     and { Breakpoint = '', BreakpointCondition = '', BreakpointRejected = '', LogPoint = '', Stopped = '' }
--   or { Breakpoint = '●', BreakpointCondition = '⊜', BreakpointRejected = '⊘', LogPoint = '◆', Stopped = '⭔' }
-- for type, icon in pairs(breakpoint_icons) do
--   local tp = 'Dap' .. type
--   local hl = (type == 'Stopped') and 'DapStop' or 'DapBreak'
--   vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
-- end

-- neotest-zig always adds `command source ~/.lldbinit`, and codelldb aborts the launch
-- when that file does not exist. Drop the command in that case.
dap.listeners.on_config["neotest-zig-lldbinit"] = function(config)
	if config.name == "Debug with neotest-zig" and not vim.uv.fs_stat(vim.fs.normalize("~/.lldbinit")) then
		config = vim.deepcopy(config)
		config.initCommands = nil
	end
	return config
end

dap.listeners.after.event_initialized["dapui_config"] = dapui.open
dap.listeners.before.event_terminated["dapui_config"] = dapui.close
dap.listeners.before.event_exited["dapui_config"] = dapui.close


-- Keymaps of LazyVim's dap extra (<leader>d), plus the F keys
local function map(lhs, rhs, desc, mode)
	vim.keymap.set(mode or "n", lhs, rhs, { desc = desc })
end
local function get_args(config)
	local args = type(config.args) == "function" and (config.args() or {}) or config.args or {}
	local args_str = type(args) == "table" and table.concat(args, " ") or args
	config = vim.deepcopy(config)
	config.args = function()
		local new_args = vim.fn.expand(vim.fn.input("Run with args: ", args_str))
		return require("dap.utils").splitstr(new_args)
	end
	return config
end

map("<leader>dB", function()
	dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, "Breakpoint Condition")
map("<leader>db", dap.toggle_breakpoint, "Toggle Breakpoint")
map("<leader>dc", dap.continue, "Run/Continue")
map("<leader>da", function()
	dap.continue({ before = get_args })
end, "Run with Args")
map("<leader>dC", dap.run_to_cursor, "Run to Cursor")
map("<leader>dg", dap.goto_, "Go to Line (No Execute)")
map("<leader>di", dap.step_into, "Step Into")
map("<leader>dj", dap.down, "Down")
map("<leader>dk", dap.up, "Up")
map("<leader>dl", dap.run_last, "Run Last")
map("<leader>do", dap.step_out, "Step Out")
map("<leader>dO", dap.step_over, "Step Over")
map("<leader>dP", dap.pause, "Pause")
map("<leader>dr", dap.repl.toggle, "Toggle REPL")
map("<leader>ds", dap.session, "Session")
map("<leader>dt", dap.terminate, "Terminate")
map("<leader>dw", function()
	require("dap.ui.widgets").hover()
end, "Widgets")
map("<leader>du", dapui.toggle, "Dap UI")
map("<leader>de", dapui.eval, "Eval", { "n", "x" })

map("<F5>", dap.continue, "Debug: Start/Continue")
map("<F1>", dap.step_into, "Debug: Step Into")
map("<F2>", dap.step_over, "Debug: Step Over")
map("<F3>", dap.step_out, "Debug: Step Out")
-- Toggle to see last session result. Without this, you can't see session output in case of unhandled exception.
map("<F7>", dapui.toggle, "Debug: See last session result.")
