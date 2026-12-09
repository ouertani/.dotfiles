-- ============================================================================
--  plugins/colorscheme.lua — every installed theme is set up here.
--
--  Switch live with <leader>fc (telescope picker, previews as you move) or
--  `:colorscheme <name>`. The last choice is persisted to
--  stdpath("state")/colorscheme and restored on next launch; `default_theme`
--  is only used when nothing is saved. plugins/ui.lua re-themes lualine on
--  every ColorScheme event.
--
--  Available: gruvbox-material, gruvbox, catppuccin(-latte|-frappe|-macchiato|-mocha),
--  rose-pine(-main|-moon|-dawn), nord, tokyonight(-night|-storm|-moon|-day),
--  kanagawa(-wave|-dragon|-lotus)
-- ============================================================================

local default_theme = "gruvbox-material"
local state_file = vim.fn.stdpath("state") .. "/colorscheme"

-- --- gruvbox-material (vimscript theme: configured via globals) ------------
vim.o.background = "dark"
vim.g.gruvbox_material_background = "hard"        -- hard | medium | soft
vim.g.gruvbox_material_foreground = "material"    -- material | mix | original
vim.g.gruvbox_material_enable_italic = 1
vim.g.gruvbox_material_enable_bold = 1
vim.g.gruvbox_material_better_performance = 1
vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
vim.g.gruvbox_material_float_style = "dim"

-- --- catppuccin -------------------------------------------------------------
require("catppuccin").setup({
	flavour = "mocha", -- latte, frappe, macchiato, mocha
	transparent_background = false,
	term_colors = true,
	color_overrides = {
		mocha = {
			base = "#06131f",
			mantle = "#040d18",
			crust = "#020811",
			surface0 = "#0e2336",
			surface1 = "#1a3550",
			surface2 = "#2a4768",
			overlay0 = "#7a8aa8",
			overlay1 = "#8d9bb8",
			overlay2 = "#a3aac4",
		},
	},
	styles = {
		comments = { "italic" },
		conditionals = { "italic" },
	},
	-- Comment fg defaults to `overlay2`, which is also used by
	-- `@punctuation.bracket` — making parens and comments visually identical.
	-- Override Comment directly so brackets keep their color.
	custom_highlights = function(_)
		return {
			Comment = { fg = "#7a8aa8", style = { "italic" } },
		}
	end,
	-- Integrations whose group module indexes sub-fields of its own options
	-- table MUST be passed as `{ enabled = true }`, not `true`. catppuccin
	-- normalizes `true` → `{ enabled = true }` only inside M.compile(); on
	-- cache-warm runs (every run after the first) the raw `true` leaks
	-- through and the integration errors with "attempt to index a boolean".
	-- Safe-as-`true`: mason, treesitter, which_key.
	integrations = {
		blink_cmp = { enabled = true },
		dropbar = { enabled = true, color_mode = true },
		gitsigns = { enabled = true },
		indent_blankline = { enabled = true, scope_color = "lavender" },
		lualine = { enabled = true },
		mason = true,
		native_lsp = { enabled = true },
		telescope = { enabled = true },
		treesitter = true,
		which_key = true,
	},
})

-- --- gruvbox / rose-pine / nord / tokyonight / kanagawa ------------------------
require("gruvbox").setup({ contrast = "hard" })
require("rose-pine").setup({ variant = "auto", styles = { italic = true } })
require("nord").setup({ transparent = false })
require("tokyonight").setup({ style = "night" })
require("kanagawa").setup({ theme = "wave", compile = false })

-- --- keep 'background' in sync with the variant ------------------------------
-- Light variants flip vim.o.background to "light" and nothing flips it back,
-- so gruvbox-material/gruvbox (which follow 'background') would render light
-- after trying e.g. catppuccin-latte. Decide it from the name before each load.
local light_variants = { "latte", "dawn", "day", "lotus" }
vim.api.nvim_create_autocmd("ColorSchemePre", {
  group = vim.api.nvim_create_augroup("dream_colorscheme_bg", { clear = true }),
  callback = function(ev)
    local light = false
    for _, v in ipairs(light_variants) do
      if ev.match:find(v, 1, true) then light = true end
    end
    vim.o.background = light and "light" or "dark"
  end,
})

-- --- load saved theme + persist future changes --------------------------------
local function read_saved()
  local f = io.open(state_file, "r")
  if not f then return nil end
  local name = vim.trim(f:read("*a") or "")
  f:close()
  return name ~= "" and name or nil
end

if not pcall(vim.cmd.colorscheme, read_saved() or default_theme) then
  vim.cmd.colorscheme(default_theme)
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("dream_colorscheme", { clear = true }),
  callback = function(ev)
    local f = io.open(state_file, "w")
    if f then f:write(ev.match); f:close() end
  end,
})
