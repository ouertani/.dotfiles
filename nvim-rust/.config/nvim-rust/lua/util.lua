local M = {}

-- Root directory of the "(Root Dir)" keymaps (find, grep, explorer, terminal, lazygit): always
-- Neovim's cwd, like `vim.g.root_spec = { "cwd" }` in the LazyVim config. LazyVim's default is
-- the LSP workspace, then the git root.
function M.root()
	return vim.uv.cwd()
end

return M
