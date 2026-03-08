# Path to your oh-my-zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Homebrew (load early so plugins and completions see brewed tools)
if [[ -x "/opt/homebrew/bin/brew" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Theme
ZSH_THEME=""

# Plugins
plugins=(
    git
    brew
    docker
    kubectl
    terraform
    aws
    rust
    python
    node
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# Starship prompt
if command -v starship &> /dev/null; then
    eval "$(starship init zsh)"
fi

# Environment variables
export EDITOR="nano"
export BROWSER="open"
export TERM="xterm-256color"

# Rust
if [[ -f "$HOME/.cargo/env" ]]; then
    source "$HOME/.cargo/env"
fi

# FZF
if command -v fzf &> /dev/null; then
    source <(fzf --zsh)
    export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi

# Zoxide
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
fi

# Aliases
if command -v eza &> /dev/null; then
    alias ll="eza -la --git"
    alias ls="eza"
elif command -v exa &> /dev/null; then
    alias ll="exa -la --git"
    alias ls="exa"
fi

if command -v bat &> /dev/null; then
    alias cat="bat"
elif command -v batcat &> /dev/null; then
    alias cat="batcat"
fi

alias grep="rg"
alias find="fd"
alias top="htop"

if command -v zoxide &> /dev/null; then
    alias cd="z"
fi

# Git aliases
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git log --oneline"
alias gd="git diff"

# Development aliases
alias serve="python -m http.server 8000"
alias myip="curl -s http://checkip.amazonaws.com"
alias weather="curl -s wttr.in"

# Docker aliases
alias d="docker"
alias dc="docker-compose"
alias dps="docker ps"

# Security aliases
alias nmap-quick="nmap -T4 -F"
alias nmap-intense="nmap -T4 -A -v"

# Functions
mkproject() {
    local name=$1
    local type=${2:-general}
    local dir="$HOME/Projects/$type/$name"
    mkdir -p "$dir"
    cd "$dir"
    
    case $type in
        rust)
            cargo init . --name "$name"
            ;;
        python)
            python -m venv venv
            touch requirements.txt
            echo "*.pyc" > .gitignore
            echo "__pycache__/" >> .gitignore
            echo "venv/" >> .gitignore
            ;;
        node)
            npm init -y
            echo "node_modules/" > .gitignore
            echo ".env" >> .gitignore
            ;;
    esac
    
    git init
    echo "# $name" > README.md
    git add .
    git commit -m "Initial commit"
}

# History
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY
setopt INC_APPEND_HISTORY

# Key bindings
bindkey "^[[A" history-search-backward
bindkey "^[[B" history-search-forward

# Load local configurations
if [[ -f "$HOME/.zshrc.local" ]]; then
    source "$HOME/.zshrc.local"
fi

# Keep new login shells at the top of a clean terminal.
if [[ -o interactive && -o login && -z "$TMUX" ]]; then
    printf '\033[H\033[2J\033[3J'
fi
