# Shortcuts

How to read the keys:

- `<leader>` is the **Space** key. `<leader>pf` means press Space, then `p`, then `f`.
- `Ctrl-x` means hold Ctrl and press `x`. `Alt-x` is the same with Alt.
- `prefix` (tmux) is **Ctrl-a**. Press it, let go, then press the next key.

## Learn these first

| Where | Keys | What it does |
|---|---|---|
| Neovim | `<leader>pf` | Find a file |
| Neovim | `gd` | Go to where something is defined |
| Neovim | `]d` | Jump to the next error |
| Neovim | `<leader>hp` | See what you changed here |
| tmux | `prefix f` | Open a project |
| tmux | `prefix \|` | Split the screen |
| Shell | `Ctrl-r` | Search old commands |

## Neovim

### Git changes in the file (gitsigns)

A *hunk* is one block of changed lines.

| Keys | What it does |
|---|---|
| `]c` / `[c` | Next / previous hunk |
| `<leader>hp` | Preview the hunk |
| `<leader>hs` | Stage or unstage the hunk (or the selected lines) |
| `<leader>hr` | Undo the hunk (or the selected lines) |
| `<leader>hb` | Who last changed this line |
| `<leader>hd` | Diff the whole file |
| `<leader>gs` | Git status window (fugitive) |

### Errors

| Keys | What it does |
|---|---|
| `]d` / `[d` | Next / previous error |
| `<leader>vd` | Show the full error |
| `<leader>cd` | Copy the error on this line |
| `<leader>tt` | List all errors (Trouble) |
| `]t` / `[t` | Next / previous item in that list |

### Select and edit functions

An action plus a target. `af` is a whole function, `if` is only its body.

| Keys | What it does |
|---|---|
| `vaf` / `vif` | Select the function / its body |
| `daf` / `dif` | Delete the function / its body |
| `yaf` | Copy the function |
| `cif` | Replace the body |

### Code (LSP)

| Keys | What it does |
|---|---|
| `gd` | Go to definition |
| `K` | Show documentation |
| `<leader>vrr` | Find where it is used |
| `<leader>vrn` | Rename it everywhere |
| `<leader>vca` | Suggested fixes |
| `<leader>f` | Format the file |

Completion menu, while typing: `Ctrl-n` / `Ctrl-p` to move, `Ctrl-y` to accept,
`Ctrl-Space` to open it. Snippets appear in the same menu. `Ctrl-s` then `;`
jumps to the next blank in a snippet, and `Ctrl-s` then `,` goes back.

### Find files

| Keys | What it does |
|---|---|
| `<leader>pf` | Find any file |
| `Ctrl-p` | Find a file tracked by git |
| `<leader>ps` | Search text in the project |
| `<leader>pws` | Search the word under the cursor |
| `<leader>E` | File explorer |
| `<leader>a` | Pin the file (Harpoon) |
| `Ctrl-e` | List pinned files |
| `Alt-1` to `Alt-4` | Open pinned file 1 to 4 |

### Debug and test

| Keys | What it does |
|---|---|
| `<leader>b` | Set or remove a breakpoint |
| `F8` | Start / continue |
| `F10` / `F11` / `F12` | Step over / into / out |
| `<leader>dS` | Show variables |
| `<leader>tr` | Run the nearest test |
| `<leader>td` | Debug the nearest test |
| `<leader>to` | Show the test output |

## tmux

| Keys | What it does |
|---|---|
| `prefix \|` | Split side by side |
| `prefix -` | Split top and bottom |
| `prefix h` `j` `k` `l` | Move left, down, up, right |
| `prefix z` | Zoom the pane; press again to go back |
| `prefix c` | New window |
| `prefix 1` to `9` | Go to that window |
| `prefix ^` | Go to the last window |
| `prefix f` | Pick a project and open it as a session |
| `prefix i` | Search the cht.sh cheat sheets |
| `prefix D` | Open your todo file |
| `prefix d` | Leave tmux running and exit (`tmux attach` returns) |
| `prefix r` | Reload the config |

Copy text: `prefix [`, move to the start, `v` to select, `y` to copy.

The session name at the bottom left turns red while tmux waits for the key after the prefix.

`prefix f` looks in `~/Projects` and `~/personal`. Change that in `tmux/tmux-sessionizer.conf`.

## Shell (zsh)

| Type | What it does |
|---|---|
| `Ctrl-r` | Search command history |
| `Ctrl-t` | Find a file and insert its path |
| `Alt-c` | Jump to a folder inside this one |
| `→` | Accept the grey suggestion |
| `z name` | Jump to a folder you have visited before |
| A folder name | Enter that folder |
| `ls` / `ll` | List files / with details and git status |
| `lt` | Folder tree |
| `cat file` | Show a file with colors |
| `lg` | Open lazygit |
| `..` / `...` | Go up one / two folders |

Commands turn green when they exist and red when mistyped.
A command that starts with a space is not saved in history.

Prompt: `~2` modified, `+1` staged, `?3` new, `-1` deleted, `⇡1` commits to push.
The arrow turns red when the last command failed.

## Changing things

| To change | Edit |
|---|---|
| Neovim keys | `lua/theprimeagen/remap.lua` |
| Neovim plugins | `lua/theprimeagen/lazy/` |
| tmux | `tmux/.tmux.conf`, then `prefix r` |
| Shell | `zsh/.zshrc`, then `exec zsh` |
| Prompt | `zsh/starship.toml` |
| This computer only, or secrets | `~/.zshrc.local` (never goes to git) |
