-- ============================================================================
--  plugins/ui.lua — statusline and diagnostic aggregators
-- ============================================================================

-- Follow the active colorscheme (plugins/colorscheme.lua). Most themes ship a
-- lualine theme under the same name as their colorscheme; catppuccin only
-- ships per-flavour ones (`catppuccin-<flavour>`; plain `catppuccin` warns
-- "theme not found"). Anything without a ship-ready theme falls back to
-- "auto". Re-run on every ColorScheme so switching via <leader>fc restyles
-- the statusline too.
local function lualine_theme()
  local name = vim.g.colors_name or ""
  if name == "catppuccin" then return "catppuccin-mocha" end
  if name:match("^tokyonight") then return "tokyonight" end
  if name:match("^kanagawa") then return "kanagawa" end
  local ok = pcall(require, "lualine.themes." .. name)
  return ok and name or "auto"
end

local lualine_opts = {
  options = {
    theme                 = lualine_theme(),
    globalstatus          = true,  -- one statusline for all windows
    component_separators  = { left = "", right = "" },
    section_separators    = { left = "", right = "" },
  },
  sections = {
    lualine_a = { "mode" },
    -- Branch + diff come from gitsigns' cached buffer vars (b:gitsigns_head /
    -- b:gitsigns_status_dict) so no git subprocess can ever run inside the
    -- statusline redraw path.
    lualine_b = {
      { "b:gitsigns_head", icon = "" },
      {
        "diff",
        source = function()
          local g = vim.b.gitsigns_status_dict
          if g then return { added = g.added, modified = g.changed, removed = g.removed } end
        end,
      },
    },
    lualine_c = { { "filename", path = 1 } },
    lualine_x = {
      { "diagnostics", sources = { "nvim_diagnostic" } },
      "encoding", "fileformat", "filetype",
    },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
}
require("lualine").setup(lualine_opts)

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("dream_lualine_theme", { clear = true }),
  callback = function()
    lualine_opts.options.theme = lualine_theme()
    require("lualine").setup(lualine_opts)
  end,
})

require("todo-comments").setup()

require("trouble").setup()
local map = function(lhs, rhs, desc) vim.keymap.set("n", lhs, rhs, { desc = desc, silent = true }) end
map("<leader>xx", "<cmd>Trouble diagnostics toggle<CR>",              "Diagnostics (Trouble)")
map("<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", "Buffer diagnostics")
map("<leader>xq", "<cmd>Trouble qflist toggle<CR>",                   "Quickfix list")
map("<leader>xl", "<cmd>Trouble loclist toggle<CR>",                  "Location list")
map("<leader>xs", "<cmd>Trouble symbols toggle focus=false<CR>",      "Symbols outline")
map("<leader>xt", "<cmd>TodoTrouble<CR>",                             "TODO comments (Trouble)")

