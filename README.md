# dotfiles

My macOS setup, managed with [chezmoi](https://www.chezmoi.io/).

## Install on a new Mac

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply --use-builtin-git true --source ~/code/dotfiles bleschunov
```

This downloads chezmoi, clones this repo into `~/code/dotfiles`, asks two
questions (git email, personal machine or not) and then:

1. installs Homebrew (and with it the Xcode Command Line Tools);
2. runs `brew bundle` on the `Brewfile` (personal-only apps behind `personal`);
3. clones oh-my-zsh, powerlevel10k and alacritty-theme;
4. writes the configs into `$HOME`;
5. installs Node and Go with mise;
6. sets up Docker on Colima (no Docker Desktop; start it with `colima start`);
7. applies macOS preferences (keyboard, trackpad, Dock, Finder, screenshots), the computer name, the firewall and no idle sleep on AC power.

`--use-builtin-git true` is only needed for that first clone, on a Mac that has
no git yet. Then: `exec zsh`, `gh auth login`, and put API keys in `~/.secrets.zsh`.

## Day to day

| Task | Command |
| --- | --- |
| Pull the repo and apply | `chezmoi update` |
| See what would change | `chezmoi diff` |
| Edit a config | `chezmoi edit ~/.zshrc` (or edit in place, then `chezmoi re-add`) |
| Add a new file | `chezmoi add ~/.config/foo/bar.toml` |
| Go to the repo | `dotcd`, then commit and push as usual |
| Add a Homebrew package | add it to `Brewfile`, then `chezmoi apply` |
| Change Node / Go version | `mise use -g node@24`, then `chezmoi re-add ~/.config/mise/config.toml` |

Configs are copied, not symlinked: after changing a file in `$HOME` (for
example nvim updating `lazy-lock.json`), run `chezmoi re-add` to bring it back
into the repo.

## Layout

```
Brewfile                         Homebrew packages (re-installed when it changes)
home/                            chezmoi source state (see .chezmoiroot)
  .chezmoi.toml.tmpl             init questions → ~/.config/chezmoi/chezmoi.toml
  .chezmoiexternal.toml          oh-my-zsh, powerlevel10k, alacritty-theme
  .chezmoiscripts/               Homebrew, brew bundle, mise, Docker/Colima, macOS settings
  dot_zshrc dot_zprofile.tmpl dot_zshenv dot_aliases.zsh dot_p10k.zsh
  dot_gitconfig.tmpl dot_gitignore
  create_private_dot_secrets.zsh ~/.secrets.zsh, created once with mode 600
  bin/executable_pycharm-wait    $EDITOR wrapper
  dot_config/nvim/ dot_config/alacritty/ dot_config/mise/
.github/workflows/check.yml      applies the dotfiles on Intel and Apple Silicon runners
```

Machine-specific values live in `~/.config/chezmoi/chezmoi.toml` (`email`,
`personal`, `brewPrefix`); change them with `chezmoi edit-config`.
`~/.gitconfig.local` is still included if it exists, for one-off overrides.

