-- Text objects, set up like LazyVim's mini.ai spec: after an operator (y, d, c, v...) use
-- a{obj} / i{obj}, e.g. yig (whole buffer), daf (function), cio (block), dia (argument).
-- f / c / o use the treesitter queries of nvim-treesitter-textobjects.
local ai = require("mini.ai")

-- g: the whole buffer; ig skips the blank lines at the start and the end (LazyVim.mini.ai_buffer)
local function ai_buffer(ai_type)
	local start_line, end_line = 1, vim.fn.line("$")
	if ai_type == "i" then
		local first_nonblank, last_nonblank = vim.fn.nextnonblank(start_line), vim.fn.prevnonblank(end_line)
		-- do nothing for a buffer with only blank lines
		if first_nonblank == 0 or last_nonblank == 0 then
			return { from = { line = start_line, col = 1 } }
		end
		start_line, end_line = first_nonblank, last_nonblank
	end
	local to_col = math.max(vim.fn.getline(end_line):len(), 1)
	return { from = { line = start_line, col = 1 }, to = { line = end_line, col = to_col } }
end

ai.setup({
	n_lines = 500,
	custom_textobjects = {
		o = ai.gen_spec.treesitter({ -- code block
			a = { "@block.outer", "@conditional.outer", "@loop.outer" },
			i = { "@block.inner", "@conditional.inner", "@loop.inner" },
		}),
		f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }), -- function
		c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }), -- class
		t = { "<([%p%w]-)%f[^<%w][^<>]->.-</%1>", "^<.->().*()</[^/]->$" }, -- tags
		d = { "%f[%d]%d+" }, -- digits
		e = { -- word with case
			{ "%u[%l%d]+%f[^%l%d]", "%f[%S][%l%d]+%f[^%l%d]", "%f[%P][%l%d]+%f[^%l%d]", "^[%l%d]+%f[^%l%d]" },
			"^().*()$",
		},
		g = ai_buffer, -- buffer
		u = ai.gen_spec.function_call(), -- u for "Usage"
		U = ai.gen_spec.function_call({ name_pattern = "[%w_]" }), -- without dot in function name
	},
})

-- labels in the which-key popup (after an operator, or in visual mode), like LazyVim
local objects = {
	{ " ", "whitespace" },
	{ '"', '" string' },
	{ "'", "' string" },
	{ "(", "() block" },
	{ ")", "() block with ws" },
	{ "<", "<> block" },
	{ ">", "<> block with ws" },
	{ "?", "user prompt" },
	{ "U", "use/call without dot" },
	{ "[", "[] block" },
	{ "]", "[] block with ws" },
	{ "_", "underscore" },
	{ "`", "` string" },
	{ "a", "argument" },
	{ "b", ")]} block" },
	{ "c", "class" },
	{ "d", "digit(s)" },
	{ "e", "CamelCase / snake_case" },
	{ "f", "function" },
	{ "g", "entire file" },
	{ "i", "indent" },
	{ "o", "block, conditional, loop" },
	{ "q", "quote `\"'" },
	{ "t", "tag" },
	{ "u", "use/call" },
	{ "{", "{} block" },
	{ "}", "{} with ws" },
}
local spec = { mode = { "o", "x" } }
for prefix, name in pairs({ i = "inside", a = "around", il = "last", ["in"] = "next", al = "last", an = "next" }) do
	spec[#spec + 1] = { prefix, group = name }
	for _, obj in ipairs(objects) do
		spec[#spec + 1] = { prefix .. obj[1], desc = obj[2] }
	end
end
require("which-key").add(spec, { notify = false })
