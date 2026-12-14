-- General keymaps, the same as LazyVim's (lua/config/keymaps.lua in LazyVim), plus the
-- terminal app launchers (<leader>l). Plugin keymaps are in their files in lua/plugins/.
-- Loaded after the plugins (init.lua), so Snacks is available.
local map = vim.keymap.set
local root = require("util").root

map("i", "jj", "<Esc>")

-- better up/down (on wrapped lines)
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- Move to window using the <ctrl> hjkl keys
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
-- <C-l> also clears the 0.13 multicursors (added with Q), like Neovim's default <C-l>: when the
-- buffer has cursors it clears them, otherwise it goes to the right window
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
map("n", "<C-l>", function()
	if #vim.api.nvim_buf_get_extmarks(0, mc_ns, 0, -1, { limit = 1 }) > 0 then
		vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
	else
		vim.cmd.wincmd("l")
	end
end, { desc = "Clear Multicursors / Go to Right Window" })

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Move Lines
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- buffers (cycling, pinning and the other <leader>b keys are in plugins/bufferline.lua)
map("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
map("n", "<leader>`", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
map("n", "<leader>bd", function()
	Snacks.bufdelete()
end, { desc = "Delete Buffer" })
map("n", "<leader>bo", function()
	Snacks.bufdelete.other()
end, { desc = "Delete Other Buffers" })
map("n", "<leader>bD", "<cmd>:bd<cr>", { desc = "Delete Buffer and Window" })

-- Clear search and stop snippet on escape
map({ "i", "n", "s" }, "<esc>", function()
	vim.cmd("noh")
	if vim.snippet.active() then
		vim.snippet.stop()
	end
	return "<esc>"
end, { expr = true, desc = "Escape and Clear hlsearch" })

-- Clear search, diff update and redraw
map("n", "<leader>ur", "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>", { desc = "Redraw / Clear hlsearch / Diff Update" })

-- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
map("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
map("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })
map("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
map("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })

-- Add undo break-points
map("i", ",", ",<c-g>u")
map("i", ".", ".<c-g>u")
map("i", ";", ";<c-g>u")

-- save file
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- keywordprg
map("n", "<leader>K", "<cmd>norm! K<cr>", { desc = "Keywordprg" })

-- better indenting
map("x", "<", "<gv")
map("x", ">", ">gv")

-- commenting
map("n", "gco", "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Below" })
map("n", "gcO", "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Above" })

-- from the LazyVim config: paste over the selection without losing the yanked text, and new
-- lines below / above without continuing a comment
map("x", "<leader>p", '"_dP', { desc = "Paste Without Yanking" })
map("n", "<leader>o", "o<Esc>^Da", { desc = "New Line Below (no comment)" })
map("n", "<leader>O", "O<Esc>^Da", { desc = "New Line Above (no comment)" })

-- new file
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })

-- location / quickfix lists (Trouble versions on <leader>xL / <leader>xQ, see plugins/trouble.lua)
map("n", "<leader>xl", function()
	local ok, err = pcall(vim.fn.getloclist(0, { winid = 0 }).winid ~= 0 and vim.cmd.lclose or vim.cmd.lopen)
	if not ok and err then
		vim.notify(err, vim.log.levels.ERROR)
	end
end, { desc = "Location List" })
map("n", "<leader>xq", function()
	local ok, err = pcall(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and vim.cmd.cclose or vim.cmd.copen)
	if not ok and err then
		vim.notify(err, vim.log.levels.ERROR)
	end
end, { desc = "Quickfix List" })

-- diagnostic
local function diagnostic_goto(next, severity)
	return function()
		vim.diagnostic.jump({
			count = (next and 1 or -1) * vim.v.count1,
			severity = severity and vim.diagnostic.severity[severity] or nil,
			float = true,
		})
	end
end
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
map("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
map("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
map("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
map("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
map("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })

-- toggle options (<leader>u), shown with their state in which-key
Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
Snacks.toggle.diagnostics():map("<leader>ud")
Snacks.toggle.line_number():map("<leader>ul")
Snacks.toggle
	.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2, name = "Conceal Level" })
	:map("<leader>uc")
Snacks.toggle
	.option("showtabline", { off = 0, on = vim.o.showtabline > 0 and vim.o.showtabline or 2, name = "Tabline" })
	:map("<leader>uA")
Snacks.toggle.treesitter():map("<leader>uT")
Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
Snacks.toggle.inlay_hints():map("<leader>uh")
-- not in LazyVim: diagnostics as virtual lines on the cursor line (default, see options.lua) or as
-- virtual text on every line
Snacks.toggle
	.new({
		name = "Diagnostic Virtual Lines",
		get = function()
			return vim.diagnostic.config().virtual_lines ~= false
		end,
		set = function(state)
			vim.diagnostic.config({
				virtual_lines = state and { current_line = true, overflow = "wrap" } or false,
				virtual_text = state and { current_line = false } or true,
			})
		end,
	})
	:map("<leader>uv")

-- lazygit (floating, like LazyVim)
map("n", "<leader>gg", function()
	Snacks.lazygit({ cwd = root() })
end, { desc = "Lazygit (Root Dir)" })
map("n", "<leader>gG", function()
	Snacks.lazygit()
end, { desc = "Lazygit (cwd)" })
map("n", "<leader>gf", function()
	Snacks.lazygit.log_file()
end, { desc = "Lazygit Current File History" })
map("n", "<leader>gl", function()
	Snacks.lazygit.log({ cwd = root() })
end, { desc = "Lazygit Log" })
map("n", "<leader>gL", function()
	Snacks.lazygit.log()
end, { desc = "Lazygit Log (cwd)" })
map({ "n", "x" }, "<leader>gB", function()
	Snacks.gitbrowse()
end, { desc = "Git Browse (open)" })
map({ "n", "x" }, "<leader>gY", function()
	Snacks.gitbrowse({
		open = function(url)
			vim.fn.setreg("+", url)
		end,
		notify = false,
	})
end, { desc = "Git Browse (copy)" })

-- quit
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })

-- highlights under cursor
map("n", "<leader>ui", vim.show_pos, { desc = "Inspect Pos" })
map("n", "<leader>uI", function()
	vim.treesitter.inspect_tree()
	vim.api.nvim_input("I")
end, { desc = "Inspect Tree" })

-- floating terminal
map("n", "<leader>fT", function()
	Snacks.terminal()
end, { desc = "Terminal (cwd)" })
map("n", "<leader>ft", function()
	Snacks.terminal(nil, { cwd = root() })
end, { desc = "Terminal (Root Dir)" })
map({ "n", "t" }, "<c-/>", function()
	Snacks.terminal(nil, { cwd = root() })
end, { desc = "Terminal (Root Dir)" })
map({ "n", "t" }, "<c-_>", function()
	Snacks.terminal(nil, { cwd = root() })
end, { desc = "which_key_ignore" })

-- windows
map("n", "<leader>-", "<C-W>s", { desc = "Split Window Below", remap = true })
map("n", "<leader>|", "<C-W>v", { desc = "Split Window Right", remap = true })
map("n", "<leader>wd", "<C-W>c", { desc = "Delete Window", remap = true })
map("n", "<leader>wm", function()
	Snacks.zen.zoom()
end, { desc = "Zoom Window" })
map("n", "<leader>uZ", function()
	Snacks.zen.zoom()
end, { desc = "Zoom Window" })

-- tabs
map("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
map("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
map("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- Launch terminal apps in a terminal buffer (<leader>l group; not in LazyVim, where <leader>l
-- opens lazy.nvim)
local launchers = {
	{ "t", "", "Terminal" },
	{ "g", "lazygit", "Lazygit" },
	{ "d", "lazydocker", "Lazydocker" },
	{ "r", "rainfrog", "Rainfrog (databases)" },
	{ "s", "serpl", "Serpl (search / replace)" },
	{ "h", "btop", "Btop (processes)" },
	{ "c", "cmus ~/Musique", "Cmus (music)" },
}

for _, launcher in ipairs(launchers) do
	local key, cmd, desc = launcher[1], launcher[2], launcher[3]
	map("n", "<leader>l" .. key, function()
		vim.cmd("terminal " .. cmd)
		vim.b.launcher = desc
	end, { desc = desc })
end

local term_group = vim.api.nvim_create_augroup("UserTerminal", {})

-- Start terminals in insert (terminal) mode, when they open in the current window
-- (terminals opened in the background by plugins don't steal the mode).
vim.api.nvim_create_autocmd("TermOpen", {
	group = term_group,
	desc = "Start terminals in insert mode",
	callback = function(ev)
		if vim.api.nvim_get_current_buf() == ev.buf then
			vim.cmd.startinsert()
		end
	end,
})

-- Close the terminal buffer when its process exits (no "[Process exited]" leftover), for the
-- launchers above and for plain shells (`:term`), whatever the exit code. Neovim's default only
-- does it for a plain shell exiting with 0. Other terminals (dap, plugins) keep their output.
vim.api.nvim_create_autocmd("TermClose", {
	group = term_group,
	nested = true,
	desc = "Close launcher and shell terminals on exit",
	callback = function(ev)
		-- neovim's own handler may already have deleted it (plain shell exiting with 0)
		if not vim.api.nvim_buf_is_valid(ev.buf) then
			return
		end
		-- snacks terminals (<leader>ft, <C-/>, lazygit) handle their own exit: they stay open on
		-- failure to show the error
		if vim.b[ev.buf].snacks_terminal then
			return
		end
		local argv = vim.api.nvim_get_chan_info(vim.bo[ev.buf].channel).argv or {}
		local name = vim.b[ev.buf].launcher
		if not name and table.concat(argv, " ") ~= vim.o.shell then
			return
		end
		local status = vim.v.event.status
		if status ~= 0 then
			vim.notify(("%s exited with code %d"):format(name or "Shell", status), vim.log.levels.WARN)
		end
		vim.schedule(function()
			if vim.api.nvim_buf_is_valid(ev.buf) then
				vim.api.nvim_buf_delete(ev.buf, { force = true })
			end
		end)
	end,
})
