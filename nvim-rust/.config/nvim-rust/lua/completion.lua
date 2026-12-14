-- Completion built into Neovim 0.12+ (replaces blink.cmp). See `:help ins-autocompletion`,
-- `:help lsp-completion` and `:help cmdline-autocompletion`.

-- Insert mode: a menu as you type, with the LSP items ("o": 'omnifunc', set by Neovim when a
-- server attaches) and words from this buffer, other windows and listed buffers (5 of each).
vim.o.autocomplete = true
vim.o.complete = "o,.^5,w^5,b^5"
-- menuone: also for a single item; noinsert: the first item is selected but not inserted, so
-- <CR> accepts it (like blink's "enter" preset); popup: documentation next to the menu;
-- fuzzy: fuzzy matching
vim.o.completeopt = "menuone,noinsert,popup,fuzzy"
vim.o.pumheight = 15

-- Let the LSP client finish accepted items: expand snippets, apply extra edits (auto-imports...)
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserCompletion", {}),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf)
		end
	end,
})

-- <CR> accepts the selected item, <C-Space> opens the menu (LSP items). <C-n> / <C-p> select,
-- <C-e> closes, <Tab> / <S-Tab> jump in snippets (Neovim defaults), <C-k> signature help
-- (lspconfig.lua).
vim.keymap.set("i", "<CR>", function()
	if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ "selected" }).selected ~= -1 then
		return "<C-y>"
	end
	return "<CR>"
end, { expr = true, desc = "Accept completion / new line" })
vim.keymap.set("i", "<C-Space>", "<C-x><C-o>", { desc = "Complete (LSP)" })

-- Command line (: / ?): suggestions in a popup menu as you type, <Tab> / arrows to move
-- through them; <Up> / <Down> keep browsing the history while the menu is open.
vim.o.wildmode = "noselect:lastused,full"
vim.o.wildoptions = "pum,fuzzy"
vim.api.nvim_create_autocmd("CmdlineChanged", {
	group = vim.api.nvim_create_augroup("UserCmdlineCompletion", {}),
	pattern = { ":", "/", "?" },
	callback = function()
		vim.fn.wildtrigger()
	end,
})
vim.keymap.set("c", "<Up>", function()
	return vim.fn.wildmenumode() == 1 and "<C-e><Up>" or "<Up>"
end, { expr = true })
vim.keymap.set("c", "<Down>", function()
	return vim.fn.wildmenumode() == 1 and "<C-e><Down>" or "<Down>"
end, { expr = true })
