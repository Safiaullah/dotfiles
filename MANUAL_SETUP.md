# Manual Setup Guide

If you prefer to set up your environment manually, follow these steps:

## Prerequisites

### 1. Install Xcode Command Line Tools
```bash
xcode-select --install
```

Wait for the installation to complete before proceeding.

## Core Tools

### 2. Install Node.js (via NVM)

```bash
# Install NVM
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# Restart terminal or source your profile
source ~/.zshrc

# Install Node.js 22
nvm install 22
nvm use 22
nvm alias default 22

# Verify
node --version  # Should show v22.x.x
npm --version   # Should show 10.x.x
```

### 3. Configure npm Global Directory

```bash
# Create directory
mkdir -p ~/.npm-global

# Configure npm
npm config set prefix '~/.npm-global'

# Create .npmrc (or copy from dotfiles)
echo 'prefix=~/.npm-global' > ~/.npmrc
```

### 4. Set Up Zsh Configuration

```bash
# Copy zshrc from dotfiles (or create symlink)
cp ~/dotfiles/zshrc ~/.zshrc

# OR create symlink
ln -s ~/dotfiles/zshrc ~/.zshrc

# Reload shell
source ~/.zshrc
```

### 5. Install Claude Code

```bash
npm install -g @anthropic-ai/claude-code

# Verify
claude --version
```

### 6. Install Python Packages

```bash
# Upgrade pip
python3 -m pip install --upgrade pip --user

# Install from requirements.txt
python3 -m pip install --user -r ~/dotfiles/requirements.txt
```

### 7. Configure Git

```bash
# Copy gitconfig from dotfiles (or create symlink)
cp ~/dotfiles/gitconfig ~/.gitconfig

# Update with your information
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Verify
git config --global --list
```

## Optional: Homebrew

### 8. Install Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# For Apple Silicon Macs, add to PATH
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zshrc
source ~/.zshrc
```

### 9. Install Homebrew Packages

```bash
# Install from Brewfile
brew bundle --file=~/dotfiles/Brewfile

# Or install individually
brew install wget tree ripgrep fzf
```

## Verification

```bash
# Check all tools
node --version
npm --version
python3 --version
git --version
claude --version
brew --version

# Check PATH
echo $PATH  # Should include .npm-global/bin

# Check npm prefix
npm config get prefix  # Should show ~/.npm-global
```

## Next Steps

1. **Authenticate Claude Code**
   ```bash
   claude
   ```

2. **Clone Your Repositories**
   ```bash
   cd ~/Desktop
   git clone https://github.com/YOUR_USERNAME/your-repo.git
   ```

3. **Install Project Dependencies**
   ```bash
   cd your-repo
   npm install
   ```

## Troubleshooting

### Issue: Command not found after installation
**Solution:** Reload your shell configuration
```bash
source ~/.zshrc
# or restart your terminal
```

### Issue: Permission denied when installing npm packages
**Solution:** Ensure npm prefix is set correctly
```bash
npm config set prefix '~/.npm-global'
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zshrc
source ~/.zshrc
```

### Issue: NVM command not found
**Solution:** Add NVM to your shell configuration
```bash
echo 'export NVM_DIR="$HOME/.nvm"' >> ~/.zshrc
echo '[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"' >> ~/.zshrc
source ~/.zshrc
```

## Additional Configuration

### SSH Keys for GitHub

```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Start ssh-agent
eval "$(ssh-agent -s)"

# Add key to ssh-agent
ssh-add ~/.ssh/id_ed25519

# Copy public key to clipboard
cat ~/.ssh/id_ed25519.pub | pbcopy

# Add to GitHub: https://github.com/settings/keys
```

### Claude Code Authentication

```bash
# Run Claude Code
claude

# Follow the prompts to:
# 1. Enter your Anthropic account email
# 2. Complete authentication in browser
# 3. Return to terminal
```

---

**Need help?** Check the main [README.md](README.md) or open an issue.

