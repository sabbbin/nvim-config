# Environment
export EDITOR=nvim VISUAL=nvim
typeset -U path PATH   # drop duplicate PATH entries
[[ -d ~/.opencode/bin ]] && path=(~/.opencode/bin $path)
path=(~/.local/bin $path)

# Enable completions with colors and menu
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# History
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE

# Type a folder name to enter it
setopt AUTO_CD

# Key bindings
bindkey -e
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# Aliases
if command -v eza &>/dev/null; then
  alias ls='eza --icons=auto --group-directories-first'
  alias ll='eza -la --icons=auto --git --group-directories-first'
  alias lt='eza --tree --level=2 --icons=auto --group-directories-first'
else
  alias ls='ls --color=auto'
  alias ll='ls -la'
fi
if command -v bat &>/dev/null; then
  alias cat='bat --paging=never --style=plain'
fi
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias vim='nvim'
alias vi='nvim'
alias lg='lazygit'

# fzf: Ctrl-r history, Ctrl-t files, Alt-c folders (rose-pine-moon colors)
if command -v fzf &>/dev/null; then
  export FZF_DEFAULT_OPTS="--height=40% --layout=reverse --border=rounded
    --color=fg:#908caa,hl:#ea9a97,fg+:#e0def4,bg+:#393552,hl+:#ea9a97
    --color=border:#44415a,header:#3e8fb0,gutter:-1,spinner:#f6c177,info:#9ccfd8
    --color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa"
  if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
  fi
  if fzf_init="$(fzf --zsh 2>/dev/null)"; then
    eval "$fzf_init"
  elif [[ -r /usr/share/doc/fzf/examples/key-bindings.zsh ]]; then
    source /usr/share/doc/fzf/examples/key-bindings.zsh   # fzf before 0.48 (Debian/Ubuntu)
  fi
  unset fzf_init
fi

# Load zoxide if installed
if command -v zoxide &>/dev/null; then
  eval "$(zoxide init zsh)"
fi

# Load starship prompt if installed
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

# mise (language versions), if installed
if [[ -x ~/.local/bin/mise ]]; then
  eval "$(~/.local/bin/mise activate zsh)"
fi

# Settings and secrets for this machine only (not in git)
[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local

# Plugins (installed by bootstrap.sh)
# Keep last: syntax highlighting must load after everything else.
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6e6a86'
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  # Arch path first, then Debian/Fedora
  for file in /usr/share/zsh/plugins/$plugin/$plugin.zsh /usr/share/$plugin/$plugin.zsh; do
    [[ -r $file ]] && source $file && break
  done
done
unset plugin file
