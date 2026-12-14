# Neovim config

Requires Neovim 0.13. `<leader>` is `<Space>`.

Plugins are managed with the built-in [vim.pack](https://neovim.io/doc/user/pack.html#vim.pack):
they are all declared in [pack.lua](lua/pack.lua) (with the build steps), and each one is set up
in its own file in `lua/plugins/`, loaded in order from `pack.lua`. Versions are locked in
`nvim-pack-lock.json`. Update with `:packupdate` (dashboard `u`), remove with `:packdel name`.

## Neovim 0.13 features used

- [ui2](https://neovim.io/doc/user/lua.html#ui2) (built-in message and cmdline UI, replaces
  noice.nvim) with `cmdheight=0`: messages go to a window at the bottom right, `g<` opens the
  message pager ([init.lua](init.lua)).
- `vim.hl.hl_op()` highlights yanked and put text, `scrolloffpad`, `previewpopup` (floating
  preview window), `messagesopt` timeout ([set.lua](lua/set.lua)).
- `v:starttime` for the startup time in the dashboard, `:packupdate`.
- Built-in defaults worth knowing: multicursor (`Q`, `<C-LeftMouse>`, `zq`), `:restart` / `ZR`,
  `]N` / `[N` (expand selection to treesitter sibling), `al` / `il` text objects.

## Plugins

| Plugin                                                                                   | Description                                                                | Config                                                   |
| ---------------------------------------------------------------------------------------- | -------------------------------------------------------------------------- | -------------------------------------------------------- |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)                            | Buffer tabline (LazyVim setup): pin, close left / right, diagnostics       | [bufferline.lua](lua/plugins/bufferline.lua)             |
| [blink.cmp](https://github.com/saghen/blink.cmp)                                         | Completion engine (LSP, path, snippets, buffer and cmdline sources)        | [blink.lua](lua/plugins/blink.lua)                       |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets)                     | Collection of VSCode-style snippets used by blink.cmp                      | -                                                        |
| [catppuccin](https://github.com/catppuccin/nvim)                                         | Default colorscheme (latte, white base)                                    | [colorscheme.lua](lua/plugins/colorscheme.lua)          |
| [tokyonight](https://github.com/folke/tokyonight.nvim)                                   | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim)                                | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [rose-pine](https://github.com/rose-pine/neovim)                                         | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim)                              | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
| [gruvbox-material](https://github.com/sainnhe/gruvbox-material)                          | Colorscheme, pick with `<leader>uC`                                        | [colorscheme.lua](lua/plugins/colorscheme.lua)           |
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
| [conform.nvim](https://github.com/stevearc/conform.nvim)                                 | Formatter runner (prettierd, stylua, rustfmt, oxfmt...), formats on save   | [conform.lua](lua/plugins/conform.lua)                   |
| [nvim-lint](https://github.com/mfussenegger/nvim-lint)                                   | Asynchronous linter runner (oxlint, shellcheck, markdownlint, yamllint...) | [lint.lua](lua/plugins/lint.lua)                         |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)                               | Default configurations for language servers                                | [lspconfig.lua](lua/plugins/lspconfig.lua)               |
| [mason.nvim](https://github.com/mason-org/mason.nvim)                                    | Installer for LSP servers, debug adapters, linters and formatters          | -                                                        |
| [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim)                | Installs and enables LSP servers through mason                             | -                                                        |
| [rustaceanvim](https://github.com/mrcjkb/rustaceanvim)                                   | Rust: rust-analyzer setup, `:RustLsp`, codelldb debugging, neotest adapter | [rustaceanvim.lua](lua/plugins/rustaceanvim.lua)         |
| [SchemaStore.nvim](https://github.com/b0o/SchemaStore.nvim)                              | JSON / YAML schemas for jsonls and yamlls                                  | -                                                        |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)                    | Treesitter parsers installer, highlighting, indentation and folding        | [treesitter.lua](lua/plugins/treesitter.lua)             |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)                       | Fuzzy finder (files, grep, buffers, git, diagnostics...)                   | [telescope.lua](lua/plugins/telescope.lua)               |
| [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | Native fzf sorter for telescope                                            | -                                                        |
| [telescope-ui-select.nvim](https://github.com/nvim-telescope/telescope-ui-select.nvim)   | Uses telescope for `vim.ui.select` (code actions, etc.)                    | -                                                        |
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
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)                         | File explorer (filesystem, buffers, git status), on the right             | [neo-tree.lua](lua/plugins/neo-tree.lua)                 |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)                              | Git signs in the gutter, hunk actions, line blame                          | [gitsigns.lua](lua/plugins/gitsigns.lua)                 |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim)                               | Git diff and file history views                                            | [diffview.lua](lua/plugins/diffview.lua)                 |
| [trouble.nvim](https://github.com/folke/trouble.nvim)                                    | Lists for diagnostics, symbols, LSP references, quickfix and location list | [trouble.lua](lua/plugins/trouble.lua)                   |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap)                                     | Debug Adapter Protocol client                                              | [debug.lua](lua/plugins/debug.lua)                       |
| [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui)                                   | UI for nvim-dap (scopes, breakpoints, stacks, REPL...)                     | -                                                        |
| [mason-nvim-dap.nvim](https://github.com/jay-babu/mason-nvim-dap.nvim)                   | Installs and configures debug adapters through mason                       | -                                                        |
| [neotest](https://github.com/nvim-neotest/neotest)                                       | Test runner framework                                                      | [neotest.lua](lua/plugins/neotest.lua)                   |
| [neotest-jest](https://github.com/nvim-neotest/neotest-jest)                             | Jest adapter for neotest                                                   | -                                                        |
| [neotest-vitest](https://github.com/marilari88/neotest-vitest)                           | Vitest adapter for neotest                                                 | -                                                        |
| [neotest-zig](https://github.com/lawrence-laz/neotest-zig)                               | Zig adapter for neotest                                                    | -                                                        |
| [nvim-nio](https://github.com/nvim-neotest/nvim-nio)                                     | Async IO library (used by neotest and nvim-dap-ui)                         | -                                                        |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)                                 | Lua utility library (used by telescope and neotest)                        | -                                                        |
| [nvim-coverage](https://github.com/andythigpen/nvim-coverage)                            | Displays test coverage in the sign column                                  | [coverage.lua](lua/plugins/coverage.lua)                 |
| [undotree](https://github.com/mbbill/undotree)                                           | Undo history visualizer                                                    | [undotree.lua](lua/plugins/undotree.lua)                 |
| [persistence.nvim](https://github.com/folke/persistence.nvim)                            | Automatic session saving / restoring                                       | [persistence.lua](lua/plugins/persistence.lua)           |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)     | Renders markdown inside the buffer                                         | [init.lua](lua/plugins/init.lua)                         |
| [markdown-preview.nvim](https://github.com/sammaji/markdown-preview.nvim)                | Live markdown preview in the browser                                       | [markdown-preview.lua](lua/plugins/markdown-preview.lua) |
| [showkeys](https://github.com/nvzone/showkeys)                                           | Shows pressed keys on screen (for streaming)                               | [showkeys.lua](lua/plugins/showkeys.lua)                 |

## Mappings

The keys are LazyVim's (its default keymaps and the telescope, dap, test, rust and leap extras),
so `<leader>` keys can be looked up in the popup (which-key, `<leader>?` for the buffer keys) or
with `<leader>sk`. "(Root Dir)" and "(cwd)" are both Neovim's working directory (like
`root_spec = { "cwd" }` in the LazyVim config, see [util.lua](lua/util.lua)). Not in LazyVim: `<leader>l`
(terminal apps), `<leader>uv` / `<leader>uB` / `<leader>uk`, `<leader>tc` / `<leader>tC`
(coverage), `<leader>gd` / `<leader>gD` / `<leader>gq` (diffview), `<leader>bj` (pick buffer).

### Top level

| Keys              | Mode | Description                 |
| ----------------- | ---- | --------------------------- |
| `<leader>,`       | n    | Switch Buffer               |
| `<leader>-`       | n    | Split Window Below          |
| `<leader>/`       | n    | Grep (Root Dir)             |
| `<leader>:`       | n    | Command History             |
| `<leader><space>` | n    | Find Files (Root Dir)       |
| `<leader>?`       | n    | Buffer Keymaps (which-key)  |
| `<leader>``       | n    | Switch to Other Buffer      |
| `<leader>E`       | n    | Explorer NeoTree (cwd)      |
| `<leader>e`       | n    | Explorer NeoTree (Root Dir) |
| `<leader>K`       | n    | Keywordprg                  |
| `<leader>\|`      | n    | Split Window Right          |

### `<leader><tab>` Tabs

| Keys                 | Mode | Description      |
| -------------------- | ---- | ---------------- |
| `<leader><tab><tab>` | n    | New Tab          |
| `<leader><tab>[`     | n    | Previous Tab     |
| `<leader><tab>]`     | n    | Next Tab         |
| `<leader><tab>d`     | n    | Close Tab        |
| `<leader><tab>f`     | n    | First Tab        |
| `<leader><tab>l`     | n    | Last Tab         |
| `<leader><tab>o`     | n    | Close Other Tabs |

### `<leader>a` AI (Claude Code)

| Keys         | Mode | Description                          |
| ------------ | ---- | ------------------------------------ |
| `<leader>ac` | n    | Toggle Claude                        |
| `<leader>af` | n    | Focus Claude                         |
| `<leader>ar` | n    | Resume Claude                        |
| `<leader>aC` | n    | Continue Claude                      |
| `<leader>ab` | n    | Add current buffer                   |
| `<leader>as` | v    | Send selection to Claude             |
| `<leader>as` | n    | Add file (in neo-tree)               |
| `<leader>aa` | n    | Accept diff                          |
| `<leader>ad` | n    | Deny diff                            |

### `<leader>b` Buffer

| Keys         | Mode | Description                 |
| ------------ | ---- | --------------------------- |
| `<leader>bb` | n    | Switch to Other Buffer      |
| `<leader>bD` | n    | Delete Buffer and Window    |
| `<leader>bd` | n    | Delete Buffer               |
| `<leader>be` | n    | Buffer Explorer             |
| `<leader>bj` | n    | Pick Buffer                 |
| `<leader>bl` | n    | Delete Buffers to the Left  |
| `<leader>bo` | n    | Delete Other Buffers        |
| `<leader>bP` | n    | Delete Non-Pinned Buffers   |
| `<leader>bp` | n    | Toggle Pin                  |
| `<leader>br` | n    | Delete Buffers to the Right |

### `<leader>c` Code

| Keys         | Mode | Description                              |
| ------------ | ---- | ---------------------------------------- |
| `<leader>cA` | n    | Source Action                            |
| `<leader>ca` | n, x | Code Action                              |
| `<leader>cC` | n    | Refresh & Display Codelens               |
| `<leader>cc` | n, x | Run Codelens                             |
| `<leader>cd` | n    | Line Diagnostics                         |
| `<leader>cF` | n, x | Format Injected Langs                    |
| `<leader>cf` | n, x | Format code                              |
| `<leader>cl` | n    | Lsp Info                                 |
| `<leader>cm` | n    | Mason                                    |
| `<leader>cp` | n    | Markdown Preview                         |
| `<leader>cR` | n    | Rename File                              |
| `<leader>cr` | n    | Rename                                   |
| `<leader>cS` | n    | LSP references/definitions/... (Trouble) |
| `<leader>cs` | n    | Symbols (Trouble)                        |

### `<leader>d` Debug

| Keys         | Mode | Description             |
| ------------ | ---- | ----------------------- |
| `<leader>da` | n    | Run with Args           |
| `<leader>dB` | n    | Breakpoint Condition    |
| `<leader>db` | n    | Toggle Breakpoint       |
| `<leader>dC` | n    | Run to Cursor           |
| `<leader>dc` | n    | Run/Continue            |
| `<leader>de` | n, x | Eval                    |
| `<leader>dg` | n    | Go to Line (No Execute) |
| `<leader>di` | n    | Step Into               |
| `<leader>dj` | n    | Down                    |
| `<leader>dk` | n    | Up                      |
| `<leader>dl` | n    | Run Last                |
| `<leader>dO` | n    | Step Over               |
| `<leader>do` | n    | Step Out                |
| `<leader>dP` | n    | Pause                   |
| `<leader>dr` | n    | Toggle REPL             |
| `<leader>ds` | n    | Session                 |
| `<leader>dt` | n    | Terminate               |
| `<leader>du` | n    | Dap UI                  |
| `<leader>dw` | n    | Widgets                 |

### `<leader>f` File / find

| Keys         | Mode | Description                 |
| ------------ | ---- | --------------------------- |
| `<leader>fB` | n    | Buffers (all)               |
| `<leader>fb` | n    | Buffers                     |
| `<leader>fc` | n    | Find Config File            |
| `<leader>fE` | n    | Explorer NeoTree (cwd)      |
| `<leader>fe` | n    | Explorer NeoTree (Root Dir) |
| `<leader>fF` | n    | Find Files (cwd)            |
| `<leader>ff` | n    | Find Files (Root Dir)       |
| `<leader>fg` | n    | Find Files (git-files)      |
| `<leader>fn` | n    | New File                    |
| `<leader>fR` | n    | Recent (cwd)                |
| `<leader>fr` | n    | Recent                      |
| `<leader>fT` | n    | Terminal (cwd)              |
| `<leader>ft` | n    | Terminal (Root Dir)         |

### `<leader>g` Git

| Keys          | Mode | Description                  |
| ------------- | ---- | ---------------------------- |
| `<leader>gB`  | n, x | Git Browse (open)            |
| `<leader>gb`  | n    | Git Blame Line               |
| `<leader>gc`  | n    | Commits                      |
| `<leader>gD`  | n    | Diff View File History       |
| `<leader>gd`  | n    | Diff View (working tree)     |
| `<leader>ge`  | n    | Git Explorer                 |
| `<leader>gf`  | n    | Lazygit Current File History |
| `<leader>gG`  | n    | Lazygit (cwd)                |
| `<leader>gg`  | n    | Lazygit (Root Dir)           |
| `<leader>ghB` | n    | Blame Buffer                 |
| `<leader>ghb` | n    | Blame Line                   |
| `<leader>ghD` | n    | Diff This ~                  |
| `<leader>ghd` | n    | Diff This                    |
| `<leader>ghp` | n    | Preview Hunk Inline          |
| `<leader>ghR` | n    | Reset Buffer                 |
| `<leader>ghr` | n, x | Reset Hunk                   |
| `<leader>ghS` | n    | Stage Buffer                 |
| `<leader>ghs` | n, x | Stage Hunk                   |
| `<leader>ghu` | n    | Undo Stage Hunk              |
| `<leader>gL`  | n    | Lazygit Log (cwd)            |
| `<leader>gl`  | n    | Lazygit Log                  |
| `<leader>gq`  | n    | Close Diff View              |
| `<leader>gs`  | n    | Status                       |
| `<leader>gY`  | n, x | Git Browse (copy)            |

### `<leader>l` Launch (terminal apps, not in LazyVim)

| Keys         | Mode | Description              |
| ------------ | ---- | ------------------------ |
| `<leader>lc` | n    | Cmus (music)             |
| `<leader>ld` | n    | Lazydocker               |
| `<leader>lg` | n    | Lazygit                  |
| `<leader>lh` | n    | Btop (processes)         |
| `<leader>lr` | n    | Rainfrog (databases)     |
| `<leader>ls` | n    | Serpl (search / replace) |
| `<leader>lt` | n    | Terminal                 |

### `<leader>q` Quit / session

| Keys         | Mode | Description                   |
| ------------ | ---- | ----------------------------- |
| `<leader>qd` | n    | Don't save this session       |
| `<leader>ql` | n    | Restore last session          |
| `<leader>qq` | n    | Quit All                      |
| `<leader>qS` | n    | Select Session                |
| `<leader>qs` | n    | Restore session (current dir) |

### `<leader>s` Search

| Keys         | Mode | Description             |
| ------------ | ---- | ----------------------- |
| `<leader>s"` | n    | Registers               |
| `<leader>s/` | n    | Search History          |
| `<leader>sa` | n    | Auto Commands           |
| `<leader>sb` | n    | Buffer                  |
| `<leader>sC` | n    | Commands                |
| `<leader>sc` | n    | Command History         |
| `<leader>sD` | n    | Workspace Diagnostics   |
| `<leader>sd` | n    | Document Diagnostics    |
| `<leader>sG` | n    | Grep (cwd)              |
| `<leader>sg` | n    | Grep (Root Dir)         |
| `<leader>sH` | n    | Search Highlight Groups |
| `<leader>sh` | n    | Help Pages              |
| `<leader>sj` | n    | Jumplist                |
| `<leader>sk` | n    | Key Maps                |
| `<leader>sl` | n    | Location List           |
| `<leader>sM` | n    | Man Pages               |
| `<leader>sm` | n    | Jump to Mark            |
| `<leader>so` | n    | Options                 |
| `<leader>sq` | n    | Quickfix List           |
| `<leader>sR` | n    | Resume                  |
| `<leader>sS` | n    | Goto Symbol (Workspace) |
| `<leader>ss` | n    | Goto Symbol             |
| `<leader>su` | n    | Undotree                |
| `<leader>sW` | n    | Word (cwd)              |
| `<leader>sW` | x    | Selection (cwd)         |
| `<leader>sw` | n    | Word (Root Dir)         |
| `<leader>sw` | x    | Selection (Root Dir)    |

### `<leader>t` Test

| Keys         | Mode | Description         |
| ------------ | ---- | ------------------- |
| `<leader>tC` | n    | Coverage summary    |
| `<leader>tc` | n    | Toggle coverage     |
| `<leader>td` | n    | Debug Nearest       |
| `<leader>tl` | n    | Run Last            |
| `<leader>tO` | n    | Toggle Output Panel |
| `<leader>to` | n    | Show Output         |
| `<leader>tr` | n    | Run Nearest         |
| `<leader>tS` | n    | Stop                |
| `<leader>ts` | n    | Toggle Summary      |
| `<leader>tT` | n    | Run All Test Files  |
| `<leader>tt` | n    | Run File            |
| `<leader>tw` | n    | Toggle Watch        |

### `<leader>u` UI toggles

| Keys         | Mode | Description                           |
| ------------ | ---- | ------------------------------------- |
| `<leader>uA` | n    | Toggle Tabline                        |
| `<leader>uB` | n    | Toggle Line Blame                     |
| `<leader>ub` | n    | Toggle Dark Background                |
| `<leader>uC` | n    | Colorscheme with Preview              |
| `<leader>uc` | n    | Toggle Conceal Level                  |
| `<leader>ud` | n    | Toggle Diagnostics                    |
| `<leader>uF` | n    | Toggle Auto Format (Buffer)           |
| `<leader>uf` | n    | Toggle Auto Format (Global)           |
| `<leader>uG` | n    | Toggle Git Signs                      |
| `<leader>uh` | n    | Toggle Inlay Hints                    |
| `<leader>uI` | n    | Inspect Tree                          |
| `<leader>ui` | n    | Inspect Pos                           |
| `<leader>uk` | n    | Showkeys                              |
| `<leader>uL` | n    | Toggle Relative Number                |
| `<leader>ul` | n    | Toggle Line Numbers                   |
| `<leader>ur` | n    | Redraw / Clear hlsearch / Diff Update |
| `<leader>us` | n    | Toggle Spelling                       |
| `<leader>uT` | n    | Toggle Treesitter Highlight           |
| `<leader>uv` | n    | Toggle Diagnostic Virtual Lines       |
| `<leader>uw` | n    | Toggle Wrap                           |
| `<leader>uZ` | n    | Zoom Window                           |

### `<leader>w` Windows

| Keys         | Mode | Description   |
| ------------ | ---- | ------------- |
| `<leader>wd` | n    | Delete Window |
| `<leader>wm` | n    | Zoom Window   |

### `<leader>x` Diagnostics / quickfix

| Keys         | Mode | Description                  |
| ------------ | ---- | ---------------------------- |
| `<leader>xL` | n    | Location List (Trouble)      |
| `<leader>xl` | n    | Location List                |
| `<leader>xQ` | n    | Quickfix List (Trouble)      |
| `<leader>xq` | n    | Quickfix List                |
| `<leader>xX` | n    | Buffer Diagnostics (Trouble) |
| `<leader>xx` | n    | Diagnostics (Trouble)        |

### LSP (when a server is attached)

| Keys                | Mode | Description                                             |
| ------------------- | ---- | ------------------------------------------------------- |
| `gd`                | n    | Goto definition                                         |
| `gr`                | n    | References                                              |
| `gI`                | n    | Goto implementation                                     |
| `gy`                | n    | Goto type definition                                    |
| `gD`                | n    | Goto declaration                                        |
| `K`                 | n    | Hover                                                   |
| `gK` / `<C-k>`      | n, i | Signature help                                          |
| `]]` / `[[`         | n    | Next / previous reference of the word (also `<A-n>/<A-p>`) |
| `<leader>cR` (Rust) | n    | Rust code action (rustaceanvim)                         |
| `<leader>dr` (Rust) | n    | Rust debuggables (rustaceanvim)                         |

### Other

| Keys                     | Mode    | Description                                     |
| ------------------------ | ------- | ----------------------------------------------- |
| `s` / `S`                | n, x, o | Leap forward / backward                         |
| `gs`                     | n, x, o | Leap from windows                               |
| `f` `F` `t` `T`          | n, x, o | Multi-line f/t with labels (flit)               |
| `gza` / `gzd` / `gzr`    | n (x)   | Add / delete / replace surrounding              |
| `]h` / `[h`, `]H` / `[H` | n       | Next / previous hunk, last / first hunk         |
| `ih`                     | o, x    | Select hunk (text object)                       |
| `]d` `[d` `]e` `[e` `]w` `[w` | n  | Next / previous diagnostic, error, warning      |
| `]q` / `[q`              | n       | Next / previous Trouble or quickfix item        |
| `<S-h>` / `<S-l>`, `[b` / `]b` | n | Previous / next buffer                          |
| `[B` / `]B`              | n       | Move buffer left / right                        |
| `<C-h/j/k/l>`            | n       | Go to the window on the left / below / above / right |
| `<C-arrows>`             | n       | Resize window                                   |
| `<A-j>` / `<A-k>`        | n, i, v | Move line(s) down / up                          |
| `<C-s>`                  | n, i, x | Save file                                       |
| `<C-/>`                  | n, t    | Toggle floating terminal (root dir)             |
| `gco` / `gcO`            | n       | Add comment below / above                       |
| `<leader>o` / `<leader>O` | n      | New line below / above, without comment         |
| `<leader>p`              | x       | Paste over the selection without yanking it     |
| `gzs`                    | n       | Surround the word with double quotes            |
| `<Esc>`                  | n, i, s | Clear search highlight, stop snippet            |
| `jj`                     | i       | Exit insert mode                                |

In neo-tree: `l` open, `h` close node, `Y` copy path, `O` open with the system app, `P` toggle
preview, `?` all mappings.

Completion (blink.cmp `enter` preset): `<CR>` accept, `<C-n>` / `<C-p>` select, `<C-Space>` open,
`<C-e>` close, `<Tab>` / `<S-Tab>` jump in snippets, `<C-b>` / `<C-f>` and `<C-d>` scroll docs,
`<C-k>` signature help.
