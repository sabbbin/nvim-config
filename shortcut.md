# Shortcuts

How to read the keys:

- `<leader>` is the **Space** key. `<leader>pf` means press Space, then `p`, then `f`.
- `Ctrl-x` means hold Ctrl and press `x`. `Alt-x` is the same with Alt.
- `prefix` (tmux) is **Ctrl-a**. Press it, let go, then press the next key.

## Learn these first

| Where | Keys | What it does |
|---|---|---|
| Neovim | `<leader>pf` | Find a file |
| Neovim | `<leader>pg` | Find text in the project |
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
| `:Git blame` | Who changed each line of the file (`gq` closes it) |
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

### Fuzzy find (Telescope)

*Fuzzy* means you type only some of the letters: `usrctl` finds `user_controller.rb`.

| Keys | What it finds |
|---|---|
| `<leader>pf` | Any file |
| `Ctrl-p` | Files tracked by git |
| `<leader>pg` | Text in the project, as you type |
| `<leader>pws` | The word under the cursor |
| `<leader>ps` | Text: type it, press Enter, then filter the results |
| `<leader>pb` | Files you have open |
| `<leader>po` | Files you opened recently in this project |
| `<leader>pm` | Functions and types in this file |
| `<leader>pd` | Errors |
| `<leader>pc` | Files changed in git |
| `<leader>pB` | Git branches (Enter switches to it) |
| `<leader>pk` | Every shortcut, when you forget one |
| `<leader>vh` | Neovim help |
| `<leader>pr` | Your last search again |

While the search window is open:

| Keys | What it does |
|---|---|
| `Ctrl-n` / `Ctrl-p` | Next / previous result |
| `Enter` | Open it |
| `Ctrl-v` / `Ctrl-x` | Open it in a split, side by side / top and bottom |
| `Ctrl-u` / `Ctrl-d` | Scroll the preview |
| `Ctrl-q` | Send all results to a list; `Ctrl-k` / `Ctrl-j` step through it |
| `Esc` `Esc` | Close |

### Jump between files

| Keys | What it does |
|---|---|
| `<leader>E` | File explorer (see below) |
| `<leader>a` | Pin the file (Harpoon) |
| `Ctrl-e` | List pinned files |
| `Alt-1` to `Alt-4` | Open pinned file 1 to 4 |

### File explorer (mini.files)

`<leader>E` opens and closes it. The file under the cursor is previewed beside the list.

| Keys | What it does |
|---|---|
| `Enter` | Open the file and close the explorer, or enter the folder |
| `l` / `h` | Open / go back a folder |
| `q` | Close |
| `g?` | Show all keys |
| `Ctrl-q` | Put all files in the folder into a list |

Edit the list like normal text, then press `=` and confirm:

| To | Do this, then `=` |
|---|---|
| Add a file | `o`, then type `name.rb` |
| Add a folder | `o`, then type `name/` |
| Rename | Change the name |
| Delete | `dd` (goes to `~/.local/share/nvim/mini.files/trash`) |
| Copy or move | `yy` or `dd`, go to the other folder, `p` |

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

### Fuzzy find in the shell (fzf)

Type `**` and press Tab to pick from a list:

| Type | What you pick |
|---|---|
| `nvim **` then Tab | A file to open |
| `cd **` then Tab | A folder to enter |
| `kill -9 **` then Tab | A running program to stop |
| `ssh **` then Tab | A server from your SSH config |

Narrow the list in any fzf window, including `Ctrl-r` and `Ctrl-t`:

| Type | Matches |
|---|---|
| `user test` | Has both, in any order |
| `'user` | Has exactly `user` |
| `^src` | Starts with `src` |
| `.go$` | Ends with `.go` |
| `!test` | Does not have `test` |

### Good to know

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
