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
		-- Update this to ensure that you have the debuggers for the langs you want
		"delve",
		-- Rust / Zig (neotest-rust, neotest-zig)
		"codelldb",
		"firefox-debug-adapter",
		"java-test",
		"java-debug-adapter",
		"js-debug-adapter",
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

-- Install golang specific config
require("dap-go").setup({
	delve = {
		-- On Windows delve must be run attached or it crashes.
		-- See https://github.com/leoluz/nvim-dap-go/blob/main/README.md#configuring
		detached = vim.fn.has("win32") == 0,
	},
})

-- Basic debugging keymaps, feel free to change to your liking!
local function map(lhs, rhs, desc)
	vim.keymap.set("n", lhs, rhs, { desc = desc })
end
map("<F5>", dap.continue, "Debug: Start/Continue")
map("<F1>", dap.step_into, "Debug: Step Into")
map("<F2>", dap.step_over, "Debug: Step Over")
map("<F3>", dap.step_out, "Debug: Step Out")
-- Toggle to see last session result. Without this, you can't see session output in case of unhandled exception.
map("<F7>", dapui.toggle, "Debug: See last session result.")
map("<leader>db", dap.toggle_breakpoint, "Toggle breakpoint")
map("<leader>dB", function()
	dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, "Set conditional breakpoint")
map("<leader>dc", dap.continue, "Start / continue")
map("<leader>di", dap.step_into, "Step into")
map("<leader>do", dap.step_over, "Step over")
map("<leader>dO", dap.step_out, "Step out")
map("<leader>du", dapui.toggle, "Toggle debug UI")
map("<leader>dr", dap.repl.toggle, "Toggle REPL")
map("<leader>dt", dap.terminate, "Terminate")
