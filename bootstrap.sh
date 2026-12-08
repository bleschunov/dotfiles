#!/usr/bin/env bash
# One-command setup for a fresh Mac:
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/bleschunov/dotfiles/main/bootstrap.sh)"
set -euo pipefail

REPO="https://github.com/bleschunov/dotfiles.git"
DIR="${DOTFILES_DIR:-$HOME/code/dotfiles}"

# Homebrew (also installs Xcode Command Line Tools, which provide git)
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"

if [ -d "$DIR/.git" ]; then
  git -C "$DIR" pull --ff-only
else
  mkdir -p "$(dirname "$DIR")"
  git clone "$REPO" "$DIR"
fi

"$DIR/install.sh" --brew
