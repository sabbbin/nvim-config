#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v nvim >/dev/null 2>&1; then
    echo "neovim is required" >&2
    exit 1
fi

mkdir -p "$HOME/.local/bin" "$HOME/.config/tmux-sessionizer" "$HOME/personal"

ln -sf "$REPO_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
ln -sf "$REPO_DIR/tmux/.tmux-cht-languages" "$HOME/.tmux-cht-languages"
ln -sf "$REPO_DIR/tmux/.tmux-cht-command" "$HOME/.tmux-cht-command"
ln -sf "$REPO_DIR/tmux/bin/tmux-sessionizer" "$HOME/.local/bin/tmux-sessionizer"
ln -sf "$REPO_DIR/tmux/bin/tmux-cht.sh" "$HOME/.local/bin/tmux-cht.sh"
ln -sf "$REPO_DIR/tmux/tmux-sessionizer.conf" "$HOME/.config/tmux-sessionizer/tmux-sessionizer.conf"
chmod +x "$REPO_DIR/tmux/bin/tmux-sessionizer" "$REPO_DIR/tmux/bin/tmux-cht.sh"

clone_if_missing() {
    local url="$1" dir="$2"
    if [[ ! -d "$dir" ]]; then
        git clone "$url" "$dir"
    fi
}

clone_if_missing https://github.com/ThePrimeagen/refactoring.nvim.git "$HOME/personal/refactoring.nvim"
clone_if_missing https://github.com/ThePrimeagen/harpoon.git "$HOME/personal/harpoon"
clone_if_missing https://github.com/ThePrimeagen/vim-with-me.git "$HOME/personal/vim-with-me"
clone_if_missing https://github.com/ThePrimeagen/dev-productivity.git "$HOME/personal/developer-productivity"

nvim --headless "+Lazy! sync" +qa

echo "Done. Restart tmux and run nvim."
