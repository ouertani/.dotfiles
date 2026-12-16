-- Motions, like LazyVim's leap extra (which replaces flash): s / S leap forward / backward,
-- gs leaps to another window; flit makes f F t T multi-line, with labels.
local map = vim.keymap.set
map({ "n", "x", "o" }, "s", "<Plug>(leap-forward)", { desc = "Leap Forward to" })
map({ "n", "x", "o" }, "S", "<Plug>(leap-backward)", { desc = "Leap Backward to" })
map({ "n", "x", "o" }, "gs", "<Plug>(leap-from-window)", { desc = "Leap from Windows" })

require("flit").setup({ labeled_modes = "nx" })
