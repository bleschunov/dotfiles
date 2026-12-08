# dotfiles

Personal shell config for macOS.

## Install

```bash
git clone git@github.com:bleschunov/dotfiles.git ~/code/dotfiles
~/code/dotfiles/install.sh          # link aliases into ~/.zshrc
~/code/dotfiles/install.sh --brew   # same, plus install tools from Brewfile
```

The installer is idempotent: it symlinks `zsh/aliases.zsh` to `~/.aliases.zsh`
and adds a `source` line to `~/.zshrc` if it is not there yet.
Existing non-symlink files are backed up, never overwritten.

## Layout

- `zsh/aliases.zsh` — shell aliases
- `Brewfile` — CLI tools the aliases rely on
- `install.sh` — installer
