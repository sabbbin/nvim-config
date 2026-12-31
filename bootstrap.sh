#!/usr/bin/env bash
# Set up Neovim, tmux and zsh on a new machine. Safe to run again.
#   --no-packages   only link configs and install Neovim plugins
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
BIN="$HOME/.local/bin"
MIN_NVIM="0.12.0"
INSTALL_PACKAGES=true
FAILED=()

case "${1:-}" in
"") ;;
--no-packages) INSTALL_PACKAGES=false ;;
*) echo "usage: $0 [--no-packages]" >&2; exit 1 ;;
esac

export PATH="$BIN:$PATH"
mkdir -p "$BIN" "$HOME/.config/tmux-sessionizer" "$HOME/personal"

say() { printf '\n==> %s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }
as_root() { if [[ $EUID -eq 0 ]]; then "$@"; else sudo "$@"; fi; }

# Run a step; if it fails, note it and carry on.
try() {
    local name="$1"; shift
    "$@" || { echo "warning: $name failed" >&2; FAILED+=("$name"); }
}

# ── Programs ─────────────────────────────────────────────
install_packages() {
    local common=(git curl tar gzip unzip tmux zsh fzf ripgrep zoxide bat nodejs npm ruby
        zsh-autosuggestions zsh-syntax-highlighting xclip fontconfig make gcc)
    local pkgs pkg
    if have pacman; then
        # pacman -S without -u on a stale system can break it, so do a full upgrade
        as_root pacman -Syu --needed --noconfirm "${common[@]}" xz fd eza starship lazygit neovim \
            tree-sitter-cli wl-clipboard go python rubygems ttf-jetbrains-mono-nerd
        return
    elif have apt-get; then
        pkgs=("${common[@]}" xz-utils fd-find eza starship lazygit wl-clipboard golang-go python3-venv ruby-dev)
        as_root apt-get update || return 1
        # Older releases lack some of these, so ask only for what exists
        local available=()
        for pkg in "${pkgs[@]}"; do
            if apt-cache show "$pkg" >/dev/null 2>&1; then
                available+=("$pkg")
            else
                echo "skipped (not available): $pkg"
            fi
        done
        as_root env DEBIAN_FRONTEND=noninteractive apt-get install -y -qq "${available[@]}" || return 1
    elif have dnf; then
        pkgs=("${common[@]}" xz fd-find eza starship lazygit wl-clipboard golang python3 ruby-devel)
        as_root dnf install -y --skip-unavailable "${pkgs[@]}" || return 1
    else
        echo "No pacman, apt or dnf found; install the programs yourself." >&2
        return 1
    fi

    # Debian and Ubuntu use different names for these two
    if ! have fd && have fdfind; then ln -sf "$(command -v fdfind)" "$BIN/fd"; fi
    if ! have bat && have batcat; then ln -sf "$(command -v batcat)" "$BIN/bat"; fi
}

nvim_ok() {
    have nvim || return 1
    local v
    v="$(nvim --version | sed -n '1s/^NVIM v\([0-9.]*\).*/\1/p')"
    [[ "$(printf '%s\n' "$MIN_NVIM" "$v" | sort -V | head -1)" == "$MIN_NVIM" ]]
}

install_nvim() {
    local tmp; tmp="$(mktemp -d)"
    curl -fsSL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz -o "$tmp/nvim.tgz" &&
        mkdir -p "$HOME/.local/opt" &&
        tar -xzf "$tmp/nvim.tgz" -C "$HOME/.local/opt" &&
        ln -sf "$HOME/.local/opt/nvim-linux-x86_64/bin/nvim" "$BIN/nvim"
    local ok=$?; rm -rf "$tmp"; hash -r; return $ok
}

install_tree_sitter() {
    curl -fsSL https://github.com/tree-sitter/tree-sitter/releases/latest/download/tree-sitter-linux-x64.gz |
        gunzip >"$BIN/tree-sitter" && chmod +x "$BIN/tree-sitter"
}

install_starship() {
    curl -fsSL https://starship.rs/install.sh | sh -s -- -y -b "$BIN" >/dev/null
}

install_font() {
    mkdir -p "$HOME/.local/share/fonts/JetBrainsMonoNerd" &&
        curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz |
        tar -xJ -C "$HOME/.local/share/fonts/JetBrainsMonoNerd" && fc-cache -f
}

if $INSTALL_PACKAGES; then
    say "Installing programs"
    try "package install" install_packages
    if [[ "$(uname -m)" == x86_64 ]]; then
        nvim_ok || try "neovim" install_nvim
        have tree-sitter || try "tree-sitter" install_tree_sitter
    fi
    have starship || try "starship" install_starship
    [[ "$(fc-list 2>/dev/null)" == *Nerd* ]] || try "nerd font" install_font
fi

if ! nvim_ok; then
    echo "Neovim $MIN_NVIM or newer is required" >&2
    exit 1
fi

# ── Configs ──────────────────────────────────────────────
# Link a file into place, keeping any real file already there as a backup.
link() {
    local src="$REPO_DIR/$1" dest="$2"
    if [[ -e "$dest" && ! "$dest" -ef "$src" ]]; then
        mv "$dest" "$dest.bak-$STAMP"
        echo "kept your old file: $dest.bak-$STAMP"
    fi
    ln -sfn "$src" "$dest"
}

say "Linking configs"
if [[ ! "$HOME/.config/nvim" -ef "$REPO_DIR" ]]; then
    link "" "$HOME/.config/nvim"
fi
link zsh/.zshrc "$HOME/.zshrc"
link zsh/starship.toml "$HOME/.config/starship.toml"
link tmux/.tmux.conf "$HOME/.tmux.conf"
link tmux/.tmux-cht-languages "$HOME/.tmux-cht-languages"
link tmux/.tmux-cht-command "$HOME/.tmux-cht-command"
link tmux/bin/tmux-sessionizer "$BIN/tmux-sessionizer"
link tmux/bin/tmux-cht.sh "$BIN/tmux-cht.sh"
link tmux/tmux-sessionizer.conf "$HOME/.config/tmux-sessionizer/tmux-sessionizer.conf"
chmod +x "$REPO_DIR/tmux/bin/tmux-sessionizer" "$REPO_DIR/tmux/bin/tmux-cht.sh"

# ── Project repos used by the shortcuts ──────────────────
clone_if_missing() {
    [[ -d "$2" ]] || try "clone $1" git clone -q "$1" "$2"
}

say "Cloning projects into ~/personal"
clone_if_missing https://github.com/ThePrimeagen/refactoring.nvim.git "$HOME/personal/refactoring.nvim"
clone_if_missing https://github.com/ThePrimeagen/harpoon.git "$HOME/personal/harpoon"
clone_if_missing https://github.com/ThePrimeagen/vim-with-me.git "$HOME/personal/vim-with-me"
clone_if_missing https://github.com/ThePrimeagen/dev-productivity.git "$HOME/personal/developer-productivity"

# ── Neovim plugins ───────────────────────────────────────
say "Installing Neovim plugins (versions from lazy-lock.json)"
try "neovim plugins" nvim --headless "+Lazy! restore" +qa >/dev/null 2>&1

say "Done"
if ((${#FAILED[@]})); then
    printf 'These steps failed (run the script again to retry):\n'
    printf '  - %s\n' "${FAILED[@]}"
fi
cat <<'EOF'
Next:
  1. Make zsh your shell:   chsh -s "$(command -v zsh)"   then log out and in
  2. Set your terminal font to "JetBrainsMono Nerd Font"
  3. Open nvim once and wait a few minutes: language tools install themselves
  4. Read shortcut.md to learn the keys
EOF
((${#FAILED[@]} == 0))
