# dotfiles

My macOS shell and editor config.

## Install

On a fresh Mac, one command:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/bleschunov/dotfiles/main/bootstrap.sh)"
```

It installs Homebrew if needed, clones this repo into `~/code/dotfiles`
(override with `DOTFILES_DIR`), installs the `Brewfile`, and runs `install.sh`.

If the repo is already cloned:

```bash
./install.sh          # link configs
./install.sh --brew   # same, plus brew bundle
```

## What it does

- Symlinks everything in `home/` into `$HOME` (existing files are moved to `*.backup.<timestamp>`).
- Clones oh-my-zsh, powerlevel10k and alacritty-theme if missing.
- Creates local-only files that are **not** in the repo:
  - `~/.gitconfig.local`: your git email (asked on first run)
  - `~/.secrets.zsh`: API keys, sourced by `.zshrc`

Re-running is safe.

## Layout

```
home/            mirrors $HOME
  .zshrc .zprofile .zshenv .aliases.zsh .p10k.zsh
  .gitconfig .gitignore
  bin/pycharm-wait        $EDITOR wrapper (needs the `pycharm` launcher)
  .config/nvim/
  .config/alacritty/alacritty.toml
Brewfile
install.sh
bootstrap.sh
```

## Not installed automatically

- nvm (`~/.nvm`), Rust (`rustup`), Yandex Cloud CLI, Google Cloud SDK, PyCharm / JetBrains Toolbox.
  The shell config tolerates them being absent.
