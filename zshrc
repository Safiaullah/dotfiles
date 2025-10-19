# ~/.zshrc
# Zsh configuration file

# ============================================================================
# PATH Configuration
# ============================================================================

# npm global packages
export PATH=~/.npm-global/bin:$PATH

# NVM configuration (if installed)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # Load nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # Load nvm bash_completion

# Homebrew (if installed on Apple Silicon)
if [ -f /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# ============================================================================
# Aliases
# ============================================================================

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ~="cd ~"

# List files
alias ll="ls -lah"
alias la="ls -A"
alias l="ls -CF"

# Git shortcuts
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git pull"
alias gd="git diff"
alias gco="git checkout"
alias gb="git branch"

# npm shortcuts
alias ni="npm install"
alias nid="npm install --save-dev"
alias nig="npm install -g"
alias nr="npm run"
alias ns="npm start"
alias nt="npm test"

# Python
alias py="python3"
alias pip="python3 -m pip"

# Quick edit configs
alias zshconfig="nano ~/.zshrc"
alias reload="source ~/.zshrc"

# ============================================================================
# Functions
# ============================================================================

# Create directory and cd into it
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Quick git commit with message
gcm() {
  git commit -m "$1"
}

# Quick git add, commit, push
gacp() {
  git add -A
  git commit -m "$1"
  git push
}

# ============================================================================
# Environment Variables
# ============================================================================

# Set default editor
export EDITOR="nano"

# Enable colors
export CLICOLOR=1
export LSCOLORS=GxFxCxDxBxegedabagaced

# ============================================================================
# Prompt Customization (Optional)
# ============================================================================

# Simple colored prompt with current directory
# PROMPT='%F{cyan}%~%f %F{green}❯%f '

# ============================================================================
# History Configuration
# ============================================================================

HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

# ============================================================================
# Auto-completion
# ============================================================================

# Enable auto-completion
autoload -Uz compinit
compinit

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# ============================================================================
# Custom Settings
# ============================================================================

# Add your custom settings below this line

