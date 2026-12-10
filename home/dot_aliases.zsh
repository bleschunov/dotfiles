# Note: gc, gp, gl, gb, gm, glog, gcm override the oh-my-zsh git plugin on purpose.

# Python / uv
function uae { uv add --editable "$1"; }
alias us='uv sync'
alias ul='uv lock'
alias r='ruff check --fix && ruff format'
alias m='mypy'

# Git
alias gc='git checkout'
alias gp='git push origin $(git branch --show-current)'
alias gl='git pull origin $(git branch --show-current)'
alias gb='git branch'
alias gm='git merge'
alias gmc='gm --continue'
alias glog='git log --oneline'
alias gs='git stash'
alias gsp='git stash pop'
alias gcm='git main'
function gr { git release "$@"; }

# Misc
function port { lsof -i :"$1"; }
alias tf='terraform'
alias n='nvim'
alias b='bat'
alias ssh-claude='ssh -t claude tmux -L remote-control attach'

# Dotfiles
alias dot='chezmoi'
alias dotcd='cd "$(chezmoi source-path)/.."'
