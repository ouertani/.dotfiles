-- ============================================================================
--  plugins/rust.lua — rustaceanvim (owns the rust-analyzer client)
--
--  rustaceanvim starts rust-analyzer itself from its ftplugin, so
--  `rust_analyzer` is deliberately NOT in the `wanted` table in lsp.lua —
--  having both would attach two rust-analyzer clients to every buffer.
--
--  vim.g.rustaceanvim is read lazily when the first Rust buffer opens, so it
--  only has to be set before that (pack.lua requires this file at startup).
--  Generic LSP keymaps (gd, K, <leader>l*, …) still come from lsp.lua's
--  LspAttach autocmd; the ones below override a few with Rust-aware versions.
-- ============================================================================

vim.g.rustaceanvim = {
  server = {
    -- Same blink.cmp capabilities every other server gets (see lsp.lua).
    capabilities = require("blink.cmp").get_lsp_capabilities(),
    on_attach = function(_, bufnr)
      local map = function(lhs, cmd, desc)
        vim.keymap.set("n", lhs, function() vim.cmd.RustLsp(cmd) end,
          { buffer = bufnr, desc = "Rust: " .. desc, silent = true })
      end

      -- Grouped code actions (rust-analyzer's richer UI than vim.lsp.buf.code_action)
      vim.keymap.set({ "n", "v" }, "<leader>la", function() vim.cmd.RustLsp("codeAction") end,
        { buffer = bufnr, desc = "Rust: code [a]ction", silent = true })
      -- Hover actions (run/debug/goto from the hover popup)
      vim.keymap.set("n", "K", function() vim.cmd.RustLsp({ "hover", "actions" }) end,
        { buffer = bufnr, desc = "Rust: hover actions", silent = true })

      map("<leader>lR", "runnables",     "[R]unnables")
      map("<leader>lt", "testables",     "[t]estables")
      map("<leader>le", "explainError",  "[e]xplain error")
      map("<leader>lE", "renderDiagnostic", "render diagnostic (full)")
      map("<leader>lx", "expandMacro",   "e[x]pand macro")
      map("<leader>lc", "openCargo",     "open [c]argo.toml")
      map("<leader>lp", "parentModule",  "[p]arent module")
      map("<leader>lj", "joinLines",     "[j]oin lines")
    end,
    default_settings = {
      ["rust-analyzer"] = {
        cargo = { allFeatures = true },
        -- Run clippy instead of `cargo check` on save.
        check = { command = "clippy" },
        procMacro = { enable = true },
      },
    },
  },
}
