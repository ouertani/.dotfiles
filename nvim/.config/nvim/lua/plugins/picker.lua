return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        files = {
          hidden = true, -- always show dotfiles (.env, .github, etc.)
          -- ignored = true, -- uncomment if you also want gitignored files
        },
      },
    },
  },
}
