# ---------------------------------------------------------------------------
# oh-my-zsh
# ---------------------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

# Custom plugins (installed by setup.sh into $ZSH/custom/plugins):
#   zsh-autosuggestions, zsh-syntax-highlighting, pyautoenv
plugins=(
  git
  zsh-autosuggestions
  tmux
  docker
  colorize
  colored-man-pages
  thefuck
  vi-mode
  pyautoenv
  fzf
  zsh-syntax-highlighting # must be last
)

# Auto-start tmux, but not inside VS Code/Cursor terminals or Claude Code
if [[ "$TERM_PROGRAM" != "vscode" && -z "$CLAUDECODE" ]]; then
  ZSH_TMUX_AUTOSTART=true
fi
ZSH_TMUX_AUTOCONNECT=false

source $ZSH/oh-my-zsh.sh

# ---------------------------------------------------------------------------
# Environment
# ---------------------------------------------------------------------------
export VISUAL=nvim
export EDITOR="$VISUAL"

export PATH="$HOME/.local/bin:$PATH"

# ---------------------------------------------------------------------------
# Aliases
# ---------------------------------------------------------------------------
alias :q="exit"
alias gst="git status"
alias gcam="git commit -am"
alias fv="fzf | xargs nvim"
alias vim="nvim"
alias ynx="yarn nx"
alias pnx="pnpx nx"
alias cdr='cd $(git rev-parse --show-toplevel)'
alias lzg='lazygit'
alias k='kubectl'

# ---------------------------------------------------------------------------
# fzf
# ---------------------------------------------------------------------------
export FZF_DEFAULT_OPTS='--bind tab:down,shift-tab:up'
export FZF_DEFAULT_COMMAND="rg --files --hidden --follow --glob '!.git'"
export FZF_ALT_C_COMMAND="fd -t d --exclude '.git' ."
bindkey -s '^p' 'fv \n'
bindkey "ç" fzf-cd-widget # Option-C when Option isn't mapped to Alt

# ---------------------------------------------------------------------------
# Language version managers
# ---------------------------------------------------------------------------
# Node (fnm)
if command -v fnm >/dev/null; then
  eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell zsh)"
fi

# Rust (Homebrew rustup is keg-only; cargo-installed binaries live in ~/.cargo/bin)
export PATH="/opt/homebrew/opt/rustup/bin:$HOME/.cargo/bin:$PATH"

# Go
export PATH="$PATH:$HOME/go/bin"

# Python (pyenv)
if command -v pyenv >/dev/null; then
  export PYENV_ROOT="$HOME/.pyenv"
  eval "$(pyenv init - zsh)"
fi

# Pulumi (installed via get.pulumi.com, not brew)
[[ -d "$HOME/.pulumi/bin" ]] && export PATH="$PATH:$HOME/.pulumi/bin"

# Machine-specific config that shouldn't live in the repo
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
