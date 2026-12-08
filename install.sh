#!/usr/bin/env bash
# Links dotfiles from ./home into $HOME and installs what they rely on.
# Safe to re-run. Usage: ./install.sh [--brew]
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FILES=(
  .zshrc .zprofile .zshenv .aliases.zsh .p10k.zsh
  .gitconfig .gitignore
  bin/pycharm-wait
  .config/nvim
  .config/alacritty/alacritty.toml
)

link() {
  local src="$DOTFILES/home/$1" dst="$HOME/$1"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.backup.$(date +%s)"
    echo "backed up $dst"
  fi
  ln -sfn "$src" "$dst"
  echo "linked $dst"
}

clone() { # clone <url> <dir>
  [ -d "$2" ] || git clone --depth=1 "$1" "$2"
}

if [ "${1:-}" = "--brew" ]; then
  brew bundle --file="$DOTFILES/Brewfile"
fi

# Things the configs expect to exist
clone https://github.com/ohmyzsh/ohmyzsh.git        "$HOME/.oh-my-zsh"
clone https://github.com/romkatv/powerlevel10k.git  "$HOME/.oh-my-zsh/custom/themes/powerlevel10k"
clone https://github.com/alacritty/alacritty-theme  "$HOME/.config/alacritty/themes"

for f in "${FILES[@]}"; do link "$f"; done

# Local-only files, never committed
if [ ! -f "$HOME/.gitconfig.local" ]; then
  email=""
  { read -rp "Git email for this machine: " email </dev/tty; } 2>/dev/null || true
  printf '[user]\n\temail = %s\n' "${email:-you@example.com}" > "$HOME/.gitconfig.local"
  echo "wrote ~/.gitconfig.local"
fi
if [ ! -f "$HOME/.secrets.zsh" ]; then
  printf '# export SOME_API_KEY=...\n' > "$HOME/.secrets.zsh"
  echo "created ~/.secrets.zsh: put your API keys there"
fi
chmod 600 "$HOME/.secrets.zsh"

echo "Done. Run: exec zsh"
