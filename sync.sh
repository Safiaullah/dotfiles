#!/bin/bash

################################################################################
# Sync Script
# Sync dotfiles from home directory to the dotfiles repository
#
# This script copies your current dotfiles from ~ to ~/dotfiles
# so you can commit and push changes to GitHub
#
# Usage: bash sync.sh
################################################################################

DOTFILES_DIR="$HOME/dotfiles"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log_info() {
    echo -e "${GREEN}[SYNC]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if dotfiles directory exists
if [ ! -d "$DOTFILES_DIR" ]; then
    log_error "Dotfiles directory not found at $DOTFILES_DIR"
    exit 1
fi

echo "================================"
echo "  Syncing Dotfiles"
echo "================================"
echo ""

# Sync files
files=(".zshrc" ".npmrc" ".gitconfig")

for file in "${files[@]}"; do
    source_file="$HOME/$file"
    dest_file="$DOTFILES_DIR/${file#.}"  # Remove leading dot
    
    if [ -f "$source_file" ] && [ ! -L "$source_file" ]; then
        cp "$source_file" "$dest_file"
        log_info "Synced $file → $dest_file"
    elif [ -L "$source_file" ]; then
        log_warn "$file is a symlink, skipping"
    else
        log_warn "$file not found, skipping"
    fi
done

# Sync requirements.txt if it exists in home
if [ -f "$HOME/requirements.txt" ]; then
    cp "$HOME/requirements.txt" "$DOTFILES_DIR/requirements.txt"
    log_info "Synced requirements.txt"
fi

echo ""
log_info "Sync complete!"
echo ""
echo "Next steps:"
echo "  cd ~/dotfiles"
echo "  git status"
echo "  git add -A"
echo "  git commit -m 'Update dotfiles'"
echo "  git push"
echo ""

