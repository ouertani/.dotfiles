-- Plugins are managed with the built-in vim.pack (`:help vim.pack`).
-- Installed in stdpath("data")/site/pack/core/opt, versions locked in nvim-pack-lock.json.
-- Update with `:packupdate` (dashboard: u), remove one with `:packdel name`.

local function gh(repo)
	return "https://github.com/" .. repo
end

-- Build steps (lazy.nvim's `build`). Must be defined before vim.pack.add() so it also runs
-- on the first install.
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("UserPackBuild", {}),
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if kind == "delete" then
			return
		end
		if name == "telescope-fzf-native.nvim" then
			local result = vim.system({ "make" }, { cwd = ev.data.path }):wait()
			if result.code ~= 0 then
				vim.notify("telescope-fzf-native: make failed\n" .. (result.stderr or ""), vim.log.levels.ERROR)
			end
		elseif name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	-- libraries
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-neotest/nvim-nio"),
	gh("MunifTanjim/nui.nvim"),
	gh("nvim-tree/nvim-web-devicons"),

	-- UI
	-- colorschemes (<leader>uC to pick one, see plugins/colorscheme.lua)
	{ src = gh("catppuccin/nvim"), name = "catppuccin" },
	gh("folke/tokyonight.nvim"),
	gh("rebelot/kanagawa.nvim"),
	{ src = gh("rose-pine/neovim"), name = "rose-pine" },
	gh("ellisonleao/gruvbox.nvim"),
	gh("sainnhe/gruvbox-material"),
	gh("gbprod/nord.nvim"),
	gh("sainnhe/everforest"),
	gh("EdenEast/nightfox.nvim"),
	gh("olimorris/onedarkpro.nvim"),
	{ src = gh("projekt0n/github-nvim-theme"), name = "github-theme" },
	gh("NLKNguyen/papercolor-theme"),
	gh("Mofiqul/vscode.nvim"),
	gh("aonemd/quietlight.vim"),
	gh("oskarnurm/koda.nvim"),
	gh("folke/which-key.nvim"),
	gh("nvim-lualine/lualine.nvim"),
	gh("akinsho/bufferline.nvim"),
	gh("Bekaboo/dropbar.nvim"),
	gh("folke/snacks.nvim"), -- dashboard only
	gh("karb94/neoscroll.nvim"),
	gh("nvzone/showkeys"),

	-- editing
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
	-- release tags ship the prebuilt Rust fuzzy matcher (no cargo build needed)
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
	gh("rafamadriz/friendly-snippets"),
	-- leap moved from GitHub to Codeberg
	"https://codeberg.org/andyg/leap.nvim",
	gh("ggandor/flit.nvim"),
	gh("kylechui/nvim-surround"),
	gh("m4xshen/hardtime.nvim"),
	gh("mbbill/undotree"),
	gh("okuuva/auto-save.nvim"),

	-- AI
	gh("coder/claudecode.nvim"),

	-- LSP, formatting, linting
	gh("mason-org/mason.nvim"),
	gh("mason-org/mason-lspconfig.nvim"),
	gh("neovim/nvim-lspconfig"),
	gh("b0o/schemastore.nvim"),
	gh("mrcjkb/rustaceanvim"),
	gh("stevearc/conform.nvim"),
	gh("mfussenegger/nvim-lint"),

	-- navigation
	gh("nvim-telescope/telescope.nvim"),
	gh("nvim-telescope/telescope-fzf-native.nvim"),
	gh("nvim-telescope/telescope-ui-select.nvim"),
	{ src = gh("nvim-neo-tree/neo-tree.nvim"), version = "v3.x" },
	gh("stevearc/oil.nvim"),
	gh("folke/trouble.nvim"),
	gh("folke/persistence.nvim"),

	-- git
	gh("lewis6991/gitsigns.nvim"),
	gh("sindrets/diffview.nvim"),

	-- debug and tests
	gh("mfussenegger/nvim-dap"),
	gh("rcarriga/nvim-dap-ui"),
	gh("jay-babu/mason-nvim-dap.nvim"),
	gh("nvim-neotest/neotest"),
	gh("nvim-neotest/neotest-jest"),
	gh("marilari88/neotest-vitest"),
	gh("lawrence-laz/neotest-zig"),
	gh("andythigpen/nvim-coverage"),

	-- markdown
	gh("MeanderingProgrammer/render-markdown.nvim"),
	gh("sammaji/markdown-preview.nvim"),
})

-- Plugin configs, in lua/plugins/. Order matters: the colorschemes first, mason (lspconfig)
-- before mason-nvim-dap (debug), treesitter before the plugins using its parsers.
for _, name in ipairs({
	"colorscheme",
	"which-key",
	"lualine",
	"bufferline",
	"init", -- dropbar, render-markdown
	"dashboard",
	"neoscroll",
	"showkeys",
	"treesitter",
	"blink",
	"leap",
	"surround",
	"hardtime",
	"undotree",
	"auto-save",
	"claudecode",
	"lspconfig",
	"rustaceanvim",
	"conform",
	"lint",
	"telescope",
	"neo-tree",
	"oil",
	"trouble",
	"persistence",
	"gitsigns",
	"diffview",
	"debug",
	"neotest",
	"coverage",
	"markdown-preview",
}) do
	require("plugins." .. name)
end
