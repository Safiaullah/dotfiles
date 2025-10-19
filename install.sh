#!/bin/bash

################################################################################
# Dotfiles Installation Script
# Automated setup of development environment from dotfiles repository
# 
# This script will:
# - Install development tools (Node.js, Python, etc.)
# - Create symlinks for configuration files
# - Set up shell configuration
# - Install packages and dependencies
#
# Usage: bash install.sh
################################################################################

set -e  # Exit on error

# ============================================================================
# Configuration
# ============================================================================

DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# ============================================================================
# Logging Functions
# ============================================================================

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

log_step() {
    echo -e "\n${BLUE}==>${NC} $1"
}

# ============================================================================
# Check Functions
# ============================================================================

check_os() {
    if [[ "$OSTYPE" != "darwin"* ]]; then
        log_error "This script is designed for macOS only"
        exit 1
    fi
    log_info "Running on macOS ✓"
}

check_dotfiles_dir() {
    if [ ! -d "$DOTFILES_DIR" ]; then
        log_error "Dotfiles directory not found at $DOTFILES_DIR"
        log_error "Please clone the dotfiles repository first:"
        log_error "git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles"
        exit 1
    fi
    log_info "Dotfiles directory found ✓"
}

# ============================================================================
# Backup Functions
# ============================================================================

backup_existing_files() {
    log_step "Backing up existing configuration files..."
    
    mkdir -p "$BACKUP_DIR"
    
    files=(".zshrc" ".npmrc" ".gitconfig")
    
    for file in "${files[@]}"; do
        if [ -f "$HOME/$file" ] && [ ! -L "$HOME/$file" ]; then
            cp "$HOME/$file" "$BACKUP_DIR/"
            log_info "Backed up $file"
        fi
    done
    
    if [ "$(ls -A $BACKUP_DIR)" ]; then
        log_info "Backup created at: $BACKUP_DIR"
    else
        rmdir "$BACKUP_DIR"
        log_info "No files to backup"
    fi
}

# ============================================================================
# Installation Functions
# ============================================================================

install_xcode_tools() {
    log_step "Installing Xcode Command Line Tools..."
    
    if xcode-select -p &> /dev/null; then
        log_info "Xcode Command Line Tools already installed ✓"
    else
        log_info "Installing Xcode Command Line Tools..."
        xcode-select --install
        log_warn "Please complete the Xcode installation and run this script again"
        exit 0
    fi
}

install_homebrew() {
    log_step "Checking for Homebrew..."
    
    if command -v brew &> /dev/null; then
        log_info "Homebrew already installed ✓"
        return 0
    fi
    
    read -p "Do you want to install Homebrew? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        log_info "Installing Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        
        # Add Homebrew to PATH for Apple Silicon
        if [ -f /opt/homebrew/bin/brew ]; then
            eval "$(/opt/homebrew/bin/brew shellenv)"
        fi
        
        log_info "Homebrew installed ✓"
    else
        log_info "Skipping Homebrew installation"
    fi
}

install_homebrew_packages() {
    if command -v brew &> /dev/null && [ -f "$DOTFILES_DIR/Brewfile" ]; then
        log_step "Installing Homebrew packages..."
        
        read -p "Do you want to install Homebrew packages from Brewfile? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            brew bundle --file="$DOTFILES_DIR/Brewfile"
            log_info "Homebrew packages installed ✓"
        else
            log_info "Skipping Homebrew packages"
        fi
    fi
}

install_nvm_and_node() {
    log_step "Installing Node.js..."
    
    # Check if NVM is already installed
    if [ -s "$HOME/.nvm/nvm.sh" ]; then
        log_info "NVM already installed ✓"
        source "$HOME/.nvm/nvm.sh"
    else
        log_info "Installing NVM..."
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
        
        # Source NVM
        export NVM_DIR="$HOME/.nvm"
        [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    fi
    
    # Install Node.js 22
    log_info "Installing Node.js 22..."
    nvm install 22
    nvm use 22
    nvm alias default 22
    
    log_info "Node.js $(node --version) installed ✓"
    log_info "npm $(npm --version) installed ✓"
}

setup_npm_global() {
    log_step "Setting up npm global directory..."
    
    mkdir -p "$HOME/.npm-global"
    npm config set prefix "$HOME/.npm-global"
    
    log_info "npm global directory configured ✓"
}

install_claude() {
    log_step "Installing Claude Code..."
    
    export PATH="$HOME/.npm-global/bin:$PATH"
    
    if command -v claude &> /dev/null; then
        log_info "Claude Code already installed ✓"
    else
        npm install -g @anthropic-ai/claude-code
        log_info "Claude Code installed ✓"
    fi
}

install_python_packages() {
    log_step "Installing Python packages..."
    
    if ! command -v python3 &> /dev/null; then
        log_error "Python 3 is not installed. Please install it first."
        return 1
    fi
    
    log_info "Python $(python3 --version) detected ✓"
    
    # Upgrade pip
    log_info "Upgrading pip..."
    python3 -m pip install --upgrade pip --user
    
    # Install packages from requirements.txt
    if [ -f "$DOTFILES_DIR/requirements.txt" ]; then
        log_info "Installing Python packages from requirements.txt..."
        python3 -m pip install --user -r "$DOTFILES_DIR/requirements.txt"
        log_info "Python packages installed ✓"
    fi
}

# ============================================================================
# Symlink Functions
# ============================================================================

create_symlinks() {
    log_step "Creating symlinks for dotfiles..."
    
    # Define files to symlink
    declare -A dotfiles
    dotfiles=(
        ["zshrc"]=".zshrc"
        ["npmrc"]=".npmrc"
        ["gitconfig"]=".gitconfig"
    )
    
    for source in "${!dotfiles[@]}"; do
        target="${dotfiles[$source]}"
        
        # Remove existing file/symlink
        if [ -e "$HOME/$target" ] || [ -L "$HOME/$target" ]; then
            rm "$HOME/$target"
        fi
        
        # Create symlink
        ln -s "$DOTFILES_DIR/$source" "$HOME/$target"
        log_info "Linked $target → $DOTFILES_DIR/$source"
    done
    
    log_info "Symlinks created ✓"
}

# ============================================================================
# Git Configuration
# ============================================================================

setup_git() {
    log_step "Configuring Git..."
    
    # Check if git is installed
    if ! command -v git &> /dev/null; then
        log_error "Git is not installed"
        return 1
    fi
    
    log_info "Git $(git --version) detected ✓"
    
    # Check if user.name is set in gitconfig
    if ! grep -q "YOUR_NAME_HERE" "$DOTFILES_DIR/gitconfig" 2>/dev/null; then
        log_info "Git user already configured in gitconfig ✓"
    else
        log_warn "Please update $DOTFILES_DIR/gitconfig with your name"
        read -p "Enter your Git username (or skip to do it later): " git_username
        if [ ! -z "$git_username" ]; then
            sed -i.bak "s/YOUR_NAME_HERE/$git_username/g" "$DOTFILES_DIR/gitconfig"
            rm "$DOTFILES_DIR/gitconfig.bak"
            log_info "Updated gitconfig with username"
        fi
    fi
    
    log_info "Git configured ✓"
}

# ============================================================================
# Verification
# ============================================================================

verify_installation() {
    log_step "Verifying installation..."
    echo ""
    
    # Source the shell to get updated PATH
    export PATH="$HOME/.npm-global/bin:$PATH"
    
    echo "✓ Node.js: $(node --version 2>/dev/null || echo 'Not found')"
    echo "✓ npm: $(npm --version 2>/dev/null || echo 'Not found')"
    echo "✓ Python: $(python3 --version 2>/dev/null || echo 'Not found')"
    echo "✓ Git: $(git --version 2>/dev/null || echo 'Not found')"
    echo "✓ Claude Code: $(claude --version 2>/dev/null || echo 'Not found (restart terminal)')"
    echo "✓ Homebrew: $(brew --version 2>/dev/null | head -1 || echo 'Not installed')"
    
    echo ""
    log_info "Installation complete! 🎉"
}

# ============================================================================
# Main Installation Flow
# ============================================================================

main() {
    echo "================================"
    echo "  Dotfiles Installation Script"
    echo "================================"
    echo ""
    
    check_os
    check_dotfiles_dir
    backup_existing_files
    install_xcode_tools
    install_homebrew
    install_homebrew_packages
    install_nvm_and_node
    setup_npm_global
    create_symlinks
    install_claude
    install_python_packages
    setup_git
    verify_installation
    
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "  Next Steps:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "1. Restart your terminal or run: source ~/.zshrc"
    echo "2. Verify git config: git config --global --list"
    echo "3. Set up Claude Code: claude"
    echo "4. Clone your GitHub repositories"
    echo "5. Review and customize ~/dotfiles/gitconfig"
    echo ""
    echo "Backup location: $BACKUP_DIR"
    echo ""
}

# Run main function
main

