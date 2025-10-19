#!/bin/bash

################################################################################
# Backup Script
# Creates a backup of your current dotfiles
#
# Usage: bash backup.sh
################################################################################

BACKUP_DIR="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() {
    echo -e "${GREEN}[BACKUP]${NC} $1"
}

echo "================================"
echo "  Backing Up Dotfiles"
echo "================================"
echo ""

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Files to backup
files=(".zshrc" ".npmrc" ".gitconfig" ".claude.json")

for file in "${files[@]}"; do
    if [ -f "$HOME/$file" ]; then
        cp "$HOME/$file" "$BACKUP_DIR/"
        log_info "Backed up $file"
    fi
done

# Backup .config directory if it exists
if [ -d "$HOME/.config" ]; then
    cp -r "$HOME/.config" "$BACKUP_DIR/"
    log_info "Backed up .config directory"
fi

echo ""
log_info "Backup complete!"
log_info "Backup location: $BACKUP_DIR"
echo ""

