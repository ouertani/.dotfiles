local M = {}

-- Project root, like LazyVim.root(): workspace of an LSP attached to the buffer, else the git
-- root, else the cwd. Used by the "(Root Dir)" keymaps (find, grep, explorer, terminal, lazygit).
function M.root()
	local buf = vim.api.nvim_get_current_buf()
	for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
		if client.root_dir then
			return client.root_dir
		end
	end
	return vim.fs.root(buf, ".git") or vim.uv.cwd()
end

return M
