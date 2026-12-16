#!/usr/bin/env bash
# Bootstraps a macOS machine from this repo. Safe to re-run.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Symlink $1 (in repo) -> $2, backing up anything already at $2
link() {
  local src="$DOTFILES/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    echo "Backing up $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -s "$src" "$dst"
  echo "Linked $dst -> $src"
}

clone() {
  [ -d "$2" ] || git clone --depth=1 "$1" "$2"
}

# --- Homebrew packages --------------------------------------------------------
if command -v brew >/dev/null; then
  brew bundle --file "$DOTFILES/Brewfile"
else
  echo "Homebrew not found; install it from https://brew.sh then re-run" >&2
  exit 1
fi

# --- oh-my-zsh + custom plugins -------------------------------------------------
clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
ZSH_PLUGINS="$HOME/.oh-my-zsh/custom/plugins"
clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_PLUGINS/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_PLUGINS/zsh-syntax-highlighting"
clone https://github.com/hsaunders1904/pyautoenv "$ZSH_PLUGINS/pyautoenv"

# --- Node (needed by Mason for ts_ls, eslint, pyright, prismals) ----------------
if ! fnm ls 2>/dev/null | grep -q default; then
  fnm install --lts
  fnm default lts-latest
fi

# --- Rust toolchain --------------------------------------------------------------
/opt/homebrew/opt/rustup/bin/rustup default stable

# --- Symlinks ---------------------------------------------------------------------
link .zshrc         "$HOME/.zshrc"
link .tmux.conf     "$HOME/.tmux.conf"
link nvim           "$HOME/.config/nvim"
link ghostty/config "$HOME/.config/ghostty/config"
# link .ideavimrc   "$HOME/.ideavimrc"

# Ghostty also reads this; the auto-generated template only contains comments
GHOSTTY_TEMPLATE="$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
if [ -f "$GHOSTTY_TEMPLATE" ] && ! grep -qv '^\s*\(#\|$\)' "$GHOSTTY_TEMPLATE"; then
  rm "$GHOSTTY_TEMPLATE"
fi

# --- Neovim plugins (pinned by lazy-lock.json) --------------------------------------
# Treesitter parsers and Mason LSP servers then install on first launch.
nvim --headless "+Lazy! restore" +qa

echo "Done. Run ./macos.sh for keyboard/trackpad preferences."
