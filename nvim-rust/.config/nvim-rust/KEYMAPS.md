# Keymaps

All the keymaps of this config. `<leader>` is `<Space>`. Mode: `n` normal, `x` visual, `o`
operator-pending (after `d`, `c`, `y`...), `i` insert, `c` command line, `t` terminal.

The keys follow LazyVim (its default keymaps plus the telescope, dap, test, rust, leap and
claudecode extras). Not in LazyVim: `<leader>l` (terminal apps), `<leader>uv` / `<leader>uB` /
`<leader>uk`, `<leader>tc` / `<leader>tC` (coverage), `<leader>gd` / `<leader>gD` / `<leader>gq`
(diffview), `<leader>bj` (pick buffer), `gzz`, `<leader>ce` / `<leader>cD` / `<leader>cx` (Rust diagnostics), `<leader>o` / `<leader>O` / `<leader>p`, `gzs`, `jj`.

In Neovim: press `<leader>` and wait for the which-key popup, `<leader>?` for the keys of the
current buffer, `<leader>sk` to search all keymaps. "(Root Dir)" and "(cwd)" both mean Neovim's
working directory (see [lua/util.lua](lua/util.lua)).

This file is generated from the live config (leader keys) and kept by hand for the rest.

## Top level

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
| `<leader>O`       | n    | New Line Above (no comment) |
| `<leader>o`       | n    | New Line Below (no comment) |
| `<leader>p`       | x    | Paste Without Yanking       |
| `<leader>\|`      | n    | Split Window Right          |

## `<leader><tab>` Tabs

| Keys                 | Mode | Description      |
| -------------------- | ---- | ---------------- |
| `<leader><tab><tab>` | n    | New Tab          |
| `<leader><tab>[`     | n    | Previous Tab     |
| `<leader><tab>]`     | n    | Next Tab         |
| `<leader><tab>d`     | n    | Close Tab        |
| `<leader><tab>f`     | n    | First Tab        |
| `<leader><tab>l`     | n    | Last Tab         |
| `<leader><tab>o`     | n    | Close Other Tabs |

## `<leader>a` AI (Claude Code)

| Keys         | Mode | Description        |
| ------------ | ---- | ------------------ |
| `<leader>aa` | n    | Accept diff        |
| `<leader>ab` | n    | Add current buffer |
| `<leader>aC` | n    | Continue Claude    |
| `<leader>ac` | n    | Toggle Claude      |
| `<leader>ad` | n    | Deny diff          |
| `<leader>af` | n    | Focus Claude       |
| `<leader>ar` | n    | Resume Claude      |
| `<leader>as` | s, x | Send to Claude     |

## `<leader>b` Buffers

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

## `<leader>c` Code

| Keys         | Mode    | Description                                                   |
| ------------ | ------- | ------------------------------------------------------------- |
| `<leader>cA` | n       | Source Action *(when an LSP server is attached)*              |
| `<leader>ca` | n, x    | Code Action *(when an LSP server is attached)*                |
| `<leader>cC` | n       | Refresh & Display Codelens *(when an LSP server is attached)* |
| `<leader>cc` | n, x    | Run Codelens *(when an LSP server is attached)*               |
| `<leader>cd` | n       | Line Diagnostics                                              |
| `<leader>cF` | n, x    | Format Injected Langs                                         |
| `<leader>cf` | n, s, x | Format code                                                   |
| `<leader>cl` | n       | Lsp Info *(when an LSP server is attached)*                   |
| `<leader>cm` | n       | Mason                                                         |
| `<leader>cp` | n       | Markdown Preview                                              |
| `<leader>cR` | n       | Code Action *(Rust files)*                                    |
| `<leader>cD` | n       | Render Diagnostic, as cargo prints it *(Rust files)*          |
| `<leader>ce` | n       | Explain Error (rustc error code) *(Rust files)*               |
| `<leader>cx` | n       | Related Diagnostics *(Rust files)*                            |
| `<leader>cR` | n       | Rename File *(when an LSP server is attached)*                |
| `<leader>cr` | n       | Rename *(when an LSP server is attached)*                     |
| `<leader>cS` | n       | LSP references/definitions/... (Trouble)                      |
| `<leader>cs` | n       | Symbols (Trouble)                                             |

## `<leader>d` Debug

| Keys         | Mode | Description                     |
| ------------ | ---- | ------------------------------- |
| `<leader>da` | n    | Run with Args                   |
| `<leader>dB` | n    | Breakpoint Condition            |
| `<leader>db` | n    | Toggle Breakpoint               |
| `<leader>dC` | n    | Run to Cursor                   |
| `<leader>dc` | n    | Run/Continue                    |
| `<leader>de` | n, x | Eval                            |
| `<leader>dg` | n    | Go to Line (No Execute)         |
| `<leader>di` | n    | Step Into                       |
| `<leader>dj` | n    | Down                            |
| `<leader>dk` | n    | Up                              |
| `<leader>dl` | n    | Run Last                        |
| `<leader>dO` | n    | Step Over                       |
| `<leader>do` | n    | Step Out                        |
| `<leader>dP` | n    | Pause                           |
| `<leader>dr` | n    | Toggle REPL                     |
| `<leader>dr` | n    | Rust Debuggables *(Rust files)* |
| `<leader>ds` | n    | Session                         |
| `<leader>dt` | n    | Terminate                       |
| `<leader>du` | n    | Dap UI                          |
| `<leader>dw` | n    | Widgets                         |

## `<leader>f` Files / find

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

## `<leader>g` Git

| Keys          | Mode | Description                                  |
| ------------- | ---- | -------------------------------------------- |
| `<leader>gB`  | n, x | Git Browse (open)                            |
| `<leader>gb`  | n    | Git Blame Line                               |
| `<leader>gc`  | n    | Commits                                      |
| `<leader>gD`  | n    | Diff View File History                       |
| `<leader>gd`  | n    | Diff View (working tree)                     |
| `<leader>ge`  | n    | Git Explorer                                 |
| `<leader>gf`  | n    | Lazygit Current File History                 |
| `<leader>gG`  | n    | Lazygit (cwd)                                |
| `<leader>gg`  | n    | Lazygit (Root Dir)                           |
| `<leader>ghB` | n    | Blame Buffer *(in git-tracked files)*        |
| `<leader>ghb` | n    | Blame Line *(in git-tracked files)*          |
| `<leader>ghD` | n    | Diff This ~ *(in git-tracked files)*         |
| `<leader>ghd` | n    | Diff This *(in git-tracked files)*           |
| `<leader>ghp` | n    | Preview Hunk Inline *(in git-tracked files)* |
| `<leader>ghR` | n    | Reset Buffer *(in git-tracked files)*        |
| `<leader>ghr` | n, x | Reset Hunk *(in git-tracked files)*          |
| `<leader>ghS` | n    | Stage Buffer *(in git-tracked files)*        |
| `<leader>ghs` | n, x | Stage Hunk *(in git-tracked files)*          |
| `<leader>ghu` | n    | Undo Stage Hunk *(in git-tracked files)*     |
| `<leader>gL`  | n    | Lazygit Log (cwd)                            |
| `<leader>gl`  | n    | Lazygit Log                                  |
| `<leader>gq`  | n    | Close Diff View                              |
| `<leader>gs`  | n    | Status                                       |
| `<leader>gY`  | n, x | Git Browse (copy)                            |

## `<leader>l` Launch terminal apps

| Keys         | Mode | Description              |
| ------------ | ---- | ------------------------ |
| `<leader>lc` | n    | Cmus (music)             |
| `<leader>ld` | n    | Lazydocker               |
| `<leader>lg` | n    | Lazygit                  |
| `<leader>lh` | n    | Btop (processes)         |
| `<leader>lr` | n    | Rainfrog (databases)     |
| `<leader>ls` | n    | Serpl (search / replace) |
| `<leader>lt` | n    | Terminal                 |

## `<leader>q` Quit

| Keys         | Mode | Description |
| ------------ | ---- | ----------- |
| `<leader>qq` | n    | Quit All    |

## `<leader>s` Search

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

## `<leader>t` Test / coverage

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

## `<leader>u` UI toggles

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

## `<leader>w` Windows

| Keys         | Mode | Description   |
| ------------ | ---- | ------------- |
| `<leader>wd` | n    | Delete Window |
| `<leader>wm` | n    | Zoom Window   |

## `<leader>x` Diagnostics / quickfix

| Keys         | Mode | Description                  |
| ------------ | ---- | ---------------------------- |
| `<leader>xL` | n    | Location List (Trouble)      |
| `<leader>xl` | n    | Location List                |
| `<leader>xQ` | n    | Quickfix List (Trouble)      |
| `<leader>xq` | n    | Quickfix List                |
| `<leader>xX` | n    | Buffer Diagnostics (Trouble) |
| `<leader>xx` | n    | Diagnostics (Trouble)        |

## LSP (when a server is attached)

| Keys                | Mode | Description                                      |
| ------------------- | ---- | ------------------------------------------------ |
| `gd`                | n    | Goto definition                                  |
| `gr`                | n    | References                                       |
| `gI`                | n    | Goto implementation                              |
| `gy`                | n    | Goto type definition                             |
| `gD`                | n    | Goto declaration                                 |
| `K`                 | n    | Hover documentation                              |
| `gK`                | n    | Signature help                                   |
| `<C-k>`             | i    | Signature help                                   |
| `]]` / `[[`         | n    | Next / previous reference of the word under the cursor |
| `<A-n>` / `<A-p>`   | n    | Next / previous reference (wraps around)         |

## Motions and editing

| Keys                          | Mode    | Description                                          |
| ----------------------------- | ------- | ---------------------------------------------------- |
| `s` / `S`                     | n, x, o | Leap forward / backward (type 2 chars, then a label) |
| `gs`                          | n, x, o | Leap to another window                               |
| `f` `F` `t` `T`               | n, x, o | Multi-line f / t with labels (flit)                  |
| `gza{motion}{char}`           | n       | Add surrounding (e.g. `gzaiw"`)                       |
| `gza{char}`                   | x       | Surround the selection                               |
| `gzd{char}` / `gzr{old}{new}` | n       | Delete / replace surrounding                         |
| `gzs`                         | n       | Surround the word with double quotes                 |
| `gzz`                         | n       | Surround the WORD (up to the spaces) with double quotes |
| `<C-g>s` / `<C-g>S`           | i       | Add a surrounding pair around the cursor             |
| `gco` / `gcO`                 | n       | Add a comment below / above                          |
| `gc{motion}` / `gcc`          | n, x    | Toggle comment (Neovim built-in)                     |
| `<A-j>` / `<A-k>`             | n, i, x | Move the line(s) down / up                           |
| `<` / `>`                     | x       | Indent, keeping the selection                        |
| `j` / `k`                     | n, x    | Move by screen line on wrapped lines                 |
| `n` / `N`                     | n, x, o | Next / previous search result, always in the same direction |
| `<C-s>`                       | n, i, x | Save the file                                        |
| `<Esc>`                       | n, i, s | Clear the search highlight, stop the snippet         |
| `jj`                          | i       | Back to normal mode                                  |
| `Q` / `<C-LeftMouse>`         | n       | Add a cursor (Neovim 0.13 multicursor)               |
| `zq{motion}`                  | n       | Add cursors at every target of the motion            |
| `gQ`                          | n       | Restore the previous cursors                         |

## Text objects (mini.ai)

After an operator (`y`, `d`, `c`, `v`...): `a{obj}` around, `i{obj}` inside, e.g. `yig` copy the
whole file, `daf` delete a function, `cio` change a block, `dia` delete an argument. `an{obj}` /
`al{obj}` use the next / last one. `f`, `c` and `o` come from treesitter (nvim-treesitter-textobjects).

| Object | Description                                    |
| ------ | ---------------------------------------------- |
| `g`    | Whole file (`ig` without the blank lines around) |
| `f`    | Function                                       |
| `c`    | Class / struct / impl                          |
| `o`    | Block, conditional, loop                       |
| `a`    | Argument                                       |
| `u`    | Function call                                  |
| `U`    | Function call, name without dot                |
| `t`    | HTML / XML tag                                 |
| `q`    | Any quote `` ` `` `"` `'`                      |
| `b`    | Any bracket `)` `]` `}`                        |
| `d`    | Digits                                         |
| `e`    | Part of a CamelCase / snake_case word          |
| `(` `[` `{` `<` `"` `'` | That pair                    |

Built into Neovim 0.13: `al` whole buffer, `il` current line without leading / trailing spaces.

## Navigation

| Keys                          | Mode | Description                                      |
| ----------------------------- | ---- | ------------------------------------------------ |
| `<C-h>` `<C-j>` `<C-k>`       | n    | Go to the window left / below / above            |
| `<C-l>`                       | n    | Clear the multicursors, else go to the right window |
| `<C-Up>` `<C-Down>` `<C-Left>` `<C-Right>` | n | Resize the window                  |
| `<S-h>` / `<S-l>`, `[b` / `]b` | n   | Previous / next buffer                           |
| `[B` / `]B`                   | n    | Move the buffer left / right in the tabline      |
| `]d` / `[d`                   | n    | Next / previous diagnostic                       |
| `]e` / `[e`, `]w` / `[w`      | n    | Next / previous error, warning                   |
| `]q` / `[q`                   | n    | Next / previous Trouble or quickfix item         |
| `]h` / `[h`, `]H` / `[H`      | n    | Next / previous hunk, last / first hunk *(git-tracked files)* |
| `ih`                          | o, x | Select the hunk (text object)                    |
| `]f` / `[f`, `]F` / `[F`      | n, x, o | Next / previous function start, end (treesitter) |
| `]c` / `[c`, `]C` / `[C`      | n, x, o | Next / previous class start, end (in diff mode: next / previous change) |
| `]a` / `[a`, `]A` / `[A`      | n, x, o | Next / previous argument start, end              |
| `<C-/>`                       | n, t | Toggle the floating terminal                     |
| `<C-w><Space>`                | n    | Window "hydra" mode (which-key)                  |

## Debug function keys

| Keys   | Mode | Description                                  |
| ------ | ---- | -------------------------------------------- |
| `<F5>` | n    | Start / continue                             |
| `<F1>` | n    | Step into                                    |
| `<F2>` | n    | Step over                                    |
| `<F3>` | n    | Step out                                     |
| `<F7>` | n    | Toggle the debug UI (see the last session)   |

## Completion menu (blink.cmp)

| Keys                          | Mode | Description                                |
| ----------------------------- | ---- | ------------------------------------------ |
| `<CR>`                        | i    | Accept                                     |
| `<C-n>` / `<C-p>`             | i, c | Select next / previous                     |
| `<C-Space>`                   | i, c | Open the menu                              |
| `<C-e>`                       | i, c | Close the menu                             |
| `<Tab>` / `<S-Tab>`           | i    | Jump to the next / previous snippet field  |
| `<C-b>` / `<C-f>` or `<C-d>`  | i    | Scroll the documentation up / down         |
| `<C-k>`                       | i    | Signature help                             |
| `<Tab>` / `<S-Tab>`           | c    | Select next / previous suggestion on the command line |

## In neo-tree

LazyVim's mappings on top of neo-tree's defaults (`?` lists them all).

| Keys      | Description                                         |
| --------- | --------------------------------------------------- |
| `l`       | Open                                                |
| `h`       | Close the node                                      |
| `Y`       | Copy the path to the clipboard                      |
| `O`       | Open with the system application                    |
| `P`       | Toggle the preview                                  |
| `H`       | Show / hide dotfiles and gitignored files           |
| `a` / `d` / `r` | Add / delete / rename                         |
| `<leader>as` | Add the file to Claude Code                      |

## In the dashboard

`f` find file, `n` new file, `g` find text, `r` recent files, `c` config files, `d` diff view,
`m` Mason, `u` update plugins, `q` quit.
