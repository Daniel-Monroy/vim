# Neovim Cheatsheet

Leader: `<Space>`

## General

| Key | Action |
| --- | --- |
| `<C-s>` | Save file |
| `<Esc>` | Clear search highlight |
| `<leader>?` | Open this cheatsheet |
| `<leader>ww` | Write file |
| `<leader>qq` | Quit all |
| `<Esc><Esc>` in terminal | Exit terminal mode |

## Windows

| Key | Action |
| --- | --- |
| `<C-h>` | Focus left window |
| `<C-j>` | Focus lower window |
| `<C-k>` | Focus upper window |
| `<C-l>` | Focus right window |
| `<C-Up>` | Increase window height |
| `<C-Down>` | Decrease window height |
| `<C-Left>` | Decrease window width |
| `<C-Right>` | Increase window width |

## Files, Explorer, Search

| Key | Action |
| --- | --- |
| `<C-b>` | Toggle NeoTree explorer |
| `<leader>e` | Toggle NeoTree reveal current file |
| `<leader>E` | NeoTree at cwd |
| `<C-p>` | Find files |
| `<leader>ff` | Find files |
| `<leader>fg` | Git files |
| `<leader>fr` | Recent files |
| `<leader><Space>` | Find open buffers |
| `<leader>/` | Search inside current buffer |
| `<leader>sg` | Live grep in project |
| `<leader>sw` | Search word under cursor |
| `<leader>ss` | Document symbols |
| `<leader>sS` | Workspace symbols |
| `<leader>sd` | Workspace diagnostics |
| `<leader>sD` | Buffer diagnostics |
| `<leader>sk` | Keymaps |
| `<leader>sc` | Commands |
| `<leader>sh` | Help |

## Buffers

| Key | Action |
| --- | --- |
| `<Tab>` | Next buffer |
| `<S-Tab>` | Previous buffer |
| `<S-h>` | Previous buffer |
| `<S-l>` | Next buffer |
| `<leader>bd` | Close buffer |
| `<leader>bD` | Force close buffer |
| `<leader>bp` | Pin buffer |
| `<leader>bP` | Close unpinned buffers |
| `<leader>br` | Close buffers to the right |
| `<leader>bl` | Close buffers to the left |

## LSP and Code

| Key | Action |
| --- | --- |
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gI` | Go to implementation |
| `gy` | Go to type definition |
| `K` | Hover |
| `<C-k>` in insert | Signature help |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>ci` | Add missing imports |
| `<leader>co` | Organize imports |
| `<leader>cf` | Format buffer |
| `<leader>cc` | Run code lens |
| `<leader>cC` | Refresh code lens |
| `<leader>cd` | Line diagnostics |
| `<leader>cL` | Run lint |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |
| `<leader>xx` | Diagnostics panel |
| `<leader>xX` | Buffer diagnostics panel |
| `<leader>cs` | Symbols panel |
| `<leader>cS` | LSP references panel |

## Completion and Snippets

| Key | Action |
| --- | --- |
| `<C-Space>` | Show completion/docs |
| `<CR>` | Accept selected completion |
| `<Tab>` | Next completion/snippet jump |
| `<S-Tab>` | Previous completion/snippet jump |
| `<C-e>` | Hide completion menu |

## Copilot

| Key | Action |
| --- | --- |
| `<leader>aa` | Copilot auth |
| `<leader>ae` | Copilot enable |
| `<leader>ad` | Copilot disable |
| `<leader>as` | Copilot status |
| `<leader>ap` | Copilot panel |
| `<C-y>` | Accept Copilot suggestion |
| `<M-w>` | Accept Copilot word |
| `<M-j>` | Accept Copilot line |
| `<M-]>` | Next Copilot suggestion |
| `<M-[>` | Previous Copilot suggestion |
| `<C-]>` | Dismiss Copilot suggestion |

## Git

| Key | Action |
| --- | --- |
| `<leader>gg` | LazyGit |
| `<leader>gS` | Fugitive Git status |
| `<leader>gn` | Create git branch |
| `<leader>gc` | Git commit |
| `<leader>gP` | Smart Git push; first push uses `git push -u origin <branch>` |
| `<leader>gF` | Git fetch |
| `<leader>gL` | Git pull |
| `<leader>gA` | Git add current file |
| `]c` | Next git change |
| `[c` | Previous git change |
| `<leader>gp` | Preview hunk |
| `<leader>gb` | Blame line |
| `<leader>gB` | Toggle line blame |
| `<leader>gd` | Diff this |
| `<leader>gD` | Diff against last commit |
| `<leader>gs` | Stage hunk |
| `<leader>gr` | Reset hunk |
| `<leader>gdo` | Open Diffview |
| `<leader>gdc` | Close Diffview |
| `<leader>gh` | Current file history |
| `<leader>gH` | Repository history |

## Laravel

| Key | Action |
| --- | --- |
| `<leader>ll` | Laravel menu |
| `<leader>la` | Artisan |
| `<leader>lr` | Routes |
| `<leader>lm` | Make |
| `<leader>lo` | Resources |
| `<leader>lc` | Commands |

## UI Toggles

| Key | Action |
| --- | --- |
| `<leader>un` | Toggle relative numbers |
| `<leader>uh` | Toggle inlay hints when supported |
