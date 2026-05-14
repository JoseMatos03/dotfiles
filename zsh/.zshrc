# -----------------------------------------------------------------------------
# Environment
# -----------------------------------------------------------------------------

export ZSH="$HOME/.oh-my-zsh"

# -----------------------------------------------------------------------------
# Oh My Zsh
# -----------------------------------------------------------------------------

# Starship handles the prompt
ZSH_THEME=""

plugins=(
  git
)

source "$ZSH/oh-my-zsh.sh"

# -----------------------------------------------------------------------------
# History
# -----------------------------------------------------------------------------

HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$HOME/.zsh_history"

setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
setopt AUTO_CD

# -----------------------------------------------------------------------------
# Completion
# -----------------------------------------------------------------------------

zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zsh/cache

# -----------------------------------------------------------------------------
# Shell Enhancements
# -----------------------------------------------------------------------------

# Prompt
eval "$(starship init zsh)"

# Better cd
eval "$(zoxide init zsh)"

# Autosuggestions
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#555555"

# Syntax highlighting (must be loaded last)
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# -----------------------------------------------------------------------------
# Aliases
# -----------------------------------------------------------------------------

# eza
alias ls='eza --icons'
alias l='eza -1 --icons'
alias ll='eza -lh --icons --git'
alias la='eza -lha --icons --git'
alias lt='eza --tree --level=2 --icons'

# Extra utilities
alias tree='eza --tree --icons'
alias lg='eza -lha --icons --git --git-ignore'
alias lda='eza -D --icons'

# -----------------------------------------------------------------------------
# Functions
# -----------------------------------------------------------------------------

# yazi cd integration
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
  local cwd

  command yazi "$@" --cwd-file="$tmp"

  IFS= read -r -d '' cwd < "$tmp"

  if [[ -n "$cwd" && "$cwd" != "$PWD" && -d "$cwd" ]]; then
    builtin cd -- "$cwd"
  fi

  rm -f -- "$tmp"
}
