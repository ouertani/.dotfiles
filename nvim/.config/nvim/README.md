# Neovim config

Requires Neovim 0.13. `<leader>` is `<Space>`.

Plugins are managed with the built-in [vim.pack](https://neovim.io/doc/user/pack.html#vim.pack):
they are all declared in [pack.lua](lua/pack.lua) (with the build steps), and each one is set up
in its own file in `lua/plugins/`, loaded in order from `pack.lua`. Versions are locked in
`nvim-pack-lock.json`. Update with `:packupdate` (dashboard `u`), remove with `:packdel name`, see
[Updating plugins](#updating-plugins).

## Updating plugins

The built-in `vim.pack` commands (`:help vim.pack`), nothing to install.

| Command                                   | What it does                                                                     |
| ----------------------------------------- | -------------------------------------------------------------------------------- |
| `:packupdate` (dashboard `u`)             | Fetch updates of all plugins and open a review tab (changelog of each plugin)    |
| `:packupdate name1 name2`                 | Same, only for these plugins (names as in `pack.lua`, e.g. `blink.cmp`)          |
| `:packupdate ++offline`                   | Review tab without downloading: browse installed plugins and their revisions     |
| `:packupdate ++lockfile`                  | Put every plugin at the revision of `nvim-pack-lock.json` (after a `git pull`)   |
| `:packdel name`                           | Delete a plugin from disk (remove it from `pack.lua` first, then `:restart`)     |
| `:packdel ++all`                          | Delete every installed plugin that `pack.lua` no longer lists                    |
| `:checkhealth vim.pack`                   | Check for problems (lockfile, git, broken installs)                              |
| `:restart` (or `ZR`)                      | Restart Neovim to load the updated plugin code                                   |

**Update everything:**

1. `:packupdate`: a new tab lists each plugin with pending commits (`]]` / `[[` jump between
   plugins, `gO` lists them).
2. Review, then `:write` to apply all the updates, or `:quit` to discard them.
3. `:restart` to use the new code.
4. Commit `nvim-pack-lock.json` (it holds the new revisions).

The `PackChanged` autocmd in [pack.lua](lua/pack.lua) runs the build steps on update:
`:TSUpdate` for the treesitter parsers, `make` for telescope-fzf-native.

**Undo an update:** `git checkout HEAD -- nvim-pack-lock.json`, `:restart`, then
`:packupdate ++offline ++lockfile name` (no `name`: all plugins) and `:write`.

**Pin a plugin:** set its `version` in `pack.lua` to the `rev` from `nvim-pack-lock.json` (or a
tag / branch / `vim.version.range()`), then `:restart`. Give it back a branch or range to
unpin. After changing `version`, run `:packupdate name ++offline` to switch to it.

**Other machine:** `git pull`, `:restart` (installs new plugins at the locked revision), then
`:packupdate ++lockfile` and `:write`.

**Tools installed by mason** (LSP servers, codelldb, linters, formatters) are separate:
`:Mason` (`<leader>cm`), then `U` updates all of them; `:MasonUpdate` refreshes the registry.

**[Blood](https://blood-lang.org)** comes from its own toolchain: `blood lsp` is used when `blood`
is in `$PATH` or in `~/.blood/bin` ([lspconfig.lua](lua/plugins/lspconfig.lua)), the parser is the
official [tree-sitter-blood](https://github.com/anomalyco/tree-sitter-blood)
([treesitter.lua](lua/plugins/treesitter.lua)), with its own [buffer options](ftplugin/blood.lua).
The indentation ([indent/blood.lua](indent/blood.lua), [lua/blood/indent.lua](lua/blood/indent.lua))
and the [highlight and fold queries](queries/blood) are unmodified copies from
[editors/nvim](https://github.com/anomalyco/blood/tree/dev/editors/nvim) at `3edf82e` (2026-12-28):
copy them again to update. `:TSUpdate` skips the Blood parser (no pinned revision): update it with
`:TSInstall! blood`. There is no formatter yet.

## Neovim 0.13 features used

- [ui2](https://neovim.io/doc/user/lua.html#ui2) (built-in message and cmdline UI, replaces
  noice.nvim) with `cmdheight=0`: messages go to a window at the bottom right, `g<` opens the
  message pager ([init.lua](init.lua)).
- `vim.hl.hl_op()` highlights yanked and put text, `scrolloffpad`, `previewpopup` (floating
  preview window), `messagesopt` timeout ([options.lua](lua/options.lua)).
- `v:starttime` for the startup time in the dashboard, `:packupdate`.
- Built-in defaults worth knowing: multicursor (`Q`, `<C-LeftMouse>`, `zq`), `:restart` / `ZR`,
  `]N` / `[N` (expand selection to treesitter sibling), `al` / `il` text objects.

## Plugins

| Plugin                                                                                   | Description                                                                | Config                                                   |
| ---------------------------------------------------------------------------------------- | -------------------------------------------------------------------------- | -------------------------------------------------------- |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)                            | Buffer tabline (LazyVim setup): pin, close left / right, diagnostics       | [bufferline.lua](lua/plugins/bufferline.lua)             |
| [blink.cmp](https://github.com/saghen/blink.cmp)                                         | Completion engine (LSP, path, snippets, buffer and cmdline sources)        | [blink.lua](lua/plugins/blink.lua)                      |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets)                     | Collection of VSCode-style snippets used by blink.cmp                      | -                                                       |
| [catppuccin](https://github.com/catppuccin/nvim)                                         | Colorscheme (latte with a white base), pick with `<leader>uC`             | [colorscheme.lua](lua/plugins/colorscheme.lua)          |
| [tokyonight](https://github.com/folke/tokyonight.nvim)                                   | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim)                                | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [rose-pine](https://github.com/rose-pine/neovim)                                         | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim)                              | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [gruvbox-material](https://github.com/sainnhe/gruvbox-material)                          | Default colorscheme (dark, hard contrast)                                  | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [nord.nvim](https://github.com/gbprod/nord.nvim)                                         | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [everforest](https://github.com/sainnhe/everforest)                                      | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [nightfox.nvim](https://github.com/EdenEast/nightfox.nvim)                               | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [onedarkpro.nvim](https://github.com/olimorris/onedarkpro.nvim)                          | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [github-nvim-theme](https://github.com/projekt0n/github-nvim-theme)                      | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [papercolor-theme](https://github.com/NLKNguyen/papercolor-theme)                        | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [vscode.nvim](https://github.com/Mofiqul/vscode.nvim)                                    | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [quietlight.vim](https://github.com/aonemd/quietlight.vim)                               | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [koda.nvim](https://github.com/oskarnurm/koda.nvim)                                      | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [auto-save.nvim](https://github.com/okuuva/auto-save.nvim)                               | Saves 2 s after editing (and formats), `:ASToggle`                         | [auto-save.lua](lua/plugins/auto-save.lua)               |
| [claudecode.nvim](https://github.com/coder/claudecode.nvim)                              | Claude Code inside Neovim (`<leader>a`)                                    | [claudecode.lua](lua/plugins/claudecode.lua)             |
| [conform.nvim](https://github.com/stevearc/conform.nvim)                                 | Formatter runner (prettierd, stylua, rustfmt...), formats on save          | [conform.lua](lua/plugins/conform.lua)                   |
| [nvim-lint](https://github.com/mfussenegger/nvim-lint)                                   | Asynchronous linter runner (shellcheck, markdownlint, yamllint...)        | [lint.lua](lua/plugins/lint.lua)                         |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)                               | Default configurations for language servers                                | [lspconfig.lua](lua/plugins/lspconfig.lua)               |
| [mason.nvim](https://github.com/mason-org/mason.nvim)                                    | Installer for LSP servers, debug adapters, linters and formatters          | -                                                        |
| [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim)                | Installs and enables LSP servers through mason                             | -                                                        |
| [rustaceanvim](https://github.com/mrcjkb/rustaceanvim)                                   | Rust: rust-analyzer setup, `:RustLsp`, codelldb debugging, neotest adapter | [rustaceanvim.lua](lua/plugins/rustaceanvim.lua)         |
| [crates.nvim](https://github.com/Saecki/crates.nvim)                                     | Cargo.toml: crate versions, completion, popup (`K`), actions; + taplo      | [crates.lua](lua/plugins/crates.lua)                     |
| [SchemaStore.nvim](https://github.com/b0o/SchemaStore.nvim)                              | JSON / YAML schemas for jsonls and yamlls                                  | -                                                        |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)                    | Treesitter parsers installer, highlighting, indentation and folding        | [treesitter.lua](lua/plugins/treesitter.lua)             |
| [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects)| Treesitter text objects queries, `]f` `]c` `]a` jumps                      | [treesitter.lua](lua/plugins/treesitter.lua)             |
| [mini.ai](https://github.com/nvim-mini/mini.ai)                                          | Text objects (`yig`, `daf`, `cio`, `dia`...), like LazyVim                 | [mini-ai.lua](lua/plugins/mini-ai.lua)                   |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)                       | Fuzzy finder (files, grep, buffers, git, diagnostics...)                   | [telescope.lua](lua/plugins/telescope.lua)               |
| [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | Native fzf sorter for telescope                                            | -                                                        |
| [which-key.nvim](https://github.com/folke/which-key.nvim)                                | Popup showing available keybindings, grouped                               | [which-key.lua](lua/plugins/which-key.lua)               |
| [leap.nvim](https://codeberg.org/andyg/leap.nvim)                                        | Jump anywhere with 2-char search labels (`s` / `S` / `gs`)                 | [leap.lua](lua/plugins/leap.lua)                         |
| [flit.nvim](https://github.com/ggandor/flit.nvim)                                        | Multi-line `f` / `t` motions with leap labels                              | [leap.lua](lua/plugins/leap.lua)                         |
| [nvim-surround](https://github.com/kylechui/nvim-surround)                               | Add / change / delete surrounding pairs (`gza` / `gzr` / `gzd`)            | [surround.lua](lua/plugins/surround.lua)                 |
| [hardtime.nvim](https://github.com/m4xshen/hardtime.nvim)                                | Hints to break bad vim habits (repeated `hjkl`, etc.)                      | [hardtime.lua](lua/plugins/hardtime.lua)                 |
| [neoscroll.nvim](https://github.com/karb94/neoscroll.nvim)                               | Smooth scrolling                                                           | [neoscroll.lua](lua/plugins/neoscroll.lua)               |
| [nui.nvim](https://github.com/MunifTanjim/nui.nvim)                                      | UI component library (used by neo-tree and hardtime)                          | -                                                        |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)                             | Statusline                                                                 | [lualine.lua](lua/plugins/lualine.lua)                   |
| [dropbar.nvim](https://github.com/Bekaboo/dropbar.nvim)                                  | VSCode-like breadcrumbs in the winbar                                      | -                                                        |
| [snacks.nvim](https://github.com/folke/snacks.nvim)                                      | Dashboard, terminal, lazygit, toggles, words... (as used by LazyVim)       | [dashboard.lua](lua/plugins/dashboard.lua)               |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)                      | File type icons                                                            | -                                                        |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)                         | File explorer (filesystem, buffers, git status), on the left              | [neo-tree.lua](lua/plugins/neo-tree.lua)                 |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)                              | Git signs in the gutter, hunk actions, line blame                          | [gitsigns.lua](lua/plugins/gitsigns.lua)                 |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim)                               | Git diff and file history views                                            | [diffview.lua](lua/plugins/diffview.lua)                 |
| [trouble.nvim](https://github.com/folke/trouble.nvim)                                    | Lists for diagnostics, symbols, LSP references, quickfix and location list | [trouble.lua](lua/plugins/trouble.lua)                   |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap)                                     | Debug Adapter Protocol client                                              | [debug.lua](lua/plugins/debug.lua)                       |
| [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui)                                   | UI for nvim-dap (scopes, breakpoints, stacks, REPL...)                     | -                                                        |
| [mason-nvim-dap.nvim](https://github.com/jay-babu/mason-nvim-dap.nvim)                   | Installs and configures debug adapters through mason                       | -                                                        |
| [neotest](https://github.com/nvim-neotest/neotest)                                       | Test runner framework                                                      | [neotest.lua](lua/plugins/neotest.lua)                   |
| [nvim-nio](https://github.com/nvim-neotest/nvim-nio)                                     | Async IO library (used by neotest and nvim-dap-ui)                         | -                                                        |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)                                 | Lua utility library (used by telescope and neotest)                        | -                                                        |
| [nvim-coverage](https://github.com/andythigpen/nvim-coverage)                            | Displays test coverage in the sign column                                  | [coverage.lua](lua/plugins/coverage.lua)                 |
| undotree (built-in `nvim.undotree`)                                                      | Undo history tree, `<leader>su` (replaces mbbill/undotree)                 | [undotree.lua](lua/plugins/undotree.lua)                 |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)     | Renders markdown inside the buffer                                         | [init.lua](lua/plugins/init.lua)                         |
| [markdown-preview.nvim](https://github.com/sammaji/markdown-preview.nvim)                | Live markdown preview in the browser                                       | [markdown-preview.lua](lua/plugins/markdown-preview.lua) |
| [showkeys](https://github.com/nvzone/showkeys)                                           | Shows pressed keys on screen (for streaming)                               | [showkeys.lua](lua/plugins/showkeys.lua)                 |

## Mappings

All the keymaps are in [KEYMAPS.md](KEYMAPS.md). They follow LazyVim; `<leader>` is `<Space>`.
In Neovim, press `<leader>` and wait for the which-key popup, or `<leader>sk` to search them.
