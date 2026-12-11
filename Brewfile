# Installed by chezmoi (.chezmoiscripts/run_onchange_before_20-brew-bundle.sh.tmpl)
# whenever this file changes. By hand: brew bundle --file=Brewfile
personal = ENV["HOMEBREW_DOTFILES_PERSONAL"] == "true"

tap "hashicorp/tap"
tap "bleschunov/tap"

# Shell & core CLI
brew "chezmoi"
brew "gh"
brew "neovim"
brew "tmux"
brew "bat"
brew "tree"
brew "websocat"

# Languages: Node and Go via mise (~/.config/mise/config.toml), Python via uv
brew "mise"
brew "uv"
brew "ruff"
brew "mypy"

# Infra & cloud
brew "hashicorp/tap/terraform"
brew "awscli"
brew "kubernetes-cli"

# Docker without Docker Desktop: Colima VM + docker CLI and plugins
brew "colima"
brew "docker"
brew "docker-compose"
brew "docker-buildx"
brew "docker-credential-helper"
cask "lens"
cask "ngrok"
cask "dbeaver-community"

# Media
brew "ffmpeg-full"
brew "yt-dlp"
brew "exiftool"

# AI
brew "ollama"
brew "rtk"
brew "bleschunov/tap/whisper-transcribe"
cask "claude"
cask "claude-code"

# Apps
cask "alacritty"
cask "font-hack-nerd-font"   # used by alacritty.toml
cask "pycharm"
cask "google-chrome"
cask "arc"
cask "telegram"
cask "postman"
cask "openvpn-connect"

if personal
  cask "protonvpn"
  cask "obs"
  cask "vlc"
  cask "blender"
  cask "steam"
end
