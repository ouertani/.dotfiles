-- ============================================================================
--  plugins/autosave.lua — okuuva/auto-save.nvim
--
--  Maintained fork of pocco81/auto-save.nvim (the original had undo/redo and
--  autoformat issues). Saves on BufLeave/FocusLost immediately, and 2s after
--  InsertLeave/TextChanged. Never saves while in insert or visual mode.
--  Toggle with :ASToggle.
-- ============================================================================

local group = vim.api.nvim_create_augroup("dream_autosave", { clear = true })

-- Emit User VisualEnter/VisualLeave so a pending save is cancelled while
-- moving text around in visual mode.
vim.api.nvim_create_autocmd("ModeChanged", {
  group = group,
  pattern = "*:[vV\x16]*",
  callback = function()
    vim.api.nvim_exec_autocmds("User", { pattern = "VisualEnter" })
  end,
})
vim.api.nvim_create_autocmd("ModeChanged", {
  group = group,
  pattern = "[vV\x16]*:*",
  callback = function()
    vim.api.nvim_exec_autocmds("User", { pattern = "VisualLeave" })
  end,
})

vim.api.nvim_create_autocmd("User", {
  group = group,
  pattern = "AutoSaveWritePost",
  callback = function(opts)
    if opts.data and opts.data.saved_buffer ~= nil then
      vim.api.nvim_echo({ { "AutoSaved " .. vim.fn.strftime("%H:%M:%S"), "Comment" } }, false, {})
    end
  end,
})

require("auto-save").setup({
  enabled = true,
  trigger_events = {
    immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
    defer_save = { "InsertLeave", "TextChanged", { "User", pattern = "VisualLeave" } },
    cancel_deferred_save = { "InsertEnter", { "User", pattern = "VisualEnter" } },
  },
  condition = function(buf)
    -- Don't save from insert mode (e.g. FocusLost while typing).
    if vim.fn.mode() == "i" then
      return false
    end
    -- Only real, modifiable file buffers.
    local bo = vim.bo[buf]
    return bo.buftype == "" and bo.modifiable and vim.api.nvim_buf_get_name(buf) ~= ""
  end,
  write_all_buffers = false,
  noautocmd = false, -- keep BufWritePre so conform's format-on-save still runs
  lockmarks = false,
  debounce_delay = 2000,
  debug = false,
})

