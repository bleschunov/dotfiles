#!/usr/bin/env bash
# Installs dotfiles: symlinks files into $HOME and wires them into ~/.zshrc.
# Safe to re-run.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$DOTFILES/$1" dst="$HOME/$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.backup.$(date +%s)"
    echo "backed up existing $dst"
  fi
  ln -sfn "$src" "$dst"
  echo "linked $dst -> $src"
}

ensure_line() {
  local line="$1" file="$2"
  touch "$file"
  grep -qxF "$line" "$file" || { printf '\n%s\n' "$line" >> "$file"; echo "added to $file: $line"; }
}

# Optional: install CLI tools from Brewfile
if [ "${1:-}" = "--brew" ]; then
  command -v brew >/dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  brew bundle --file="$DOTFILES/Brewfile"
fi

link zsh/aliases.zsh .aliases.zsh
ensure_line '[ -f ~/.aliases.zsh ] && source ~/.aliases.zsh' "$HOME/.zshrc"

echo "Done. Run: exec zsh"
