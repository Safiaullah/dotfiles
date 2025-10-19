# 💻 Dotfiles - macOS Development Environment

Personal dotfiles and setup scripts for quickly setting up a new MacBook with your development environment.

## 🚀 Quick Start (New MacBook)

### Option 1: Automated Installation (Recommended)

```bash
# Clone this repository
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Run the installation script
bash install.sh
```

### Option 2: Manual Installation

Follow the step-by-step instructions in [MANUAL_SETUP.md](MANUAL_SETUP.md)

## 📦 What's Included

### Configuration Files
- **`.zshrc`** - Zsh shell configuration
- **`.npmrc`** - npm global directory configuration
- **`.gitconfig`** - Git configuration (with placeholders for your info)
- **`requirements.txt`** - Python packages

### Scripts
- **`install.sh`** - Automated installation script for new machines
- **`backup.sh`** - Backup current config files before updating
- **`sync.sh`** - Sync dotfiles from your home directory to this repo

### Tools Installed
- ✅ Xcode Command Line Tools
- ✅ Node.js v22 (via NVM)
- ✅ npm with custom global directory
- ✅ Claude Code CLI
- ✅ Python packages (BeautifulSoup, Requests, etc.)
- ✅ Git configuration
- 🔧 Homebrew (optional)

## 📋 System Information

- **OS**: macOS (darwin 22.6.0+)
- **Shell**: Zsh (default on modern macOS)
- **Node.js**: v22.20.0
- **npm**: 10.9.3
- **Python**: 3.9.6+
- **Claude Code**: 2.0.22+

## 🔧 Installation Details

### What the install script does:

1. **Checks macOS compatibility**
2. **Installs Xcode Command Line Tools** (if not present)
3. **Installs NVM** and **Node.js 22**
4. **Configures npm** global directory at `~/.npm-global`
5. **Sets up Zsh** configuration with PATH exports
6. **Installs Claude Code** globally
7. **Installs Python packages** from requirements.txt
8. **Configures Git** with your user information
9. **Optionally installs Homebrew**

### Dotfiles installed:

The script will create symlinks from your home directory to the dotfiles in this repo:
- `~/.zshrc` → `~/dotfiles/zshrc`
- `~/.npmrc` → `~/dotfiles/npmrc`
- `~/.gitconfig` → `~/dotfiles/gitconfig`

## 🔄 Keeping Your Dotfiles Updated

### On Your Current Mac (Saving Changes)

When you make changes to your config files, sync them back to this repo:

```bash
cd ~/dotfiles
bash sync.sh
git add -A
git commit -m "Update dotfiles"
git push
```

### On Your New Mac (Updating)

Pull the latest changes:

```bash
cd ~/dotfiles
git pull
bash install.sh  # Re-run to apply updates
```

## 📝 Customization

Before installing on a new machine, update these files:

1. **`gitconfig`** - Add your name and email
2. **`requirements.txt`** - Add/remove Python packages
3. **`install.sh`** - Modify installation steps if needed

## 🛠️ Manual Commands

### Backup current dotfiles
```bash
bash backup.sh
```

### Sync dotfiles from home to repo
```bash
bash sync.sh
```

### Install/update dotfiles
```bash
bash install.sh
```

## 📁 Directory Structure

```
dotfiles/
├── README.md           # This file
├── MANUAL_SETUP.md     # Step-by-step manual setup guide
├── install.sh          # Automated installation script
├── backup.sh           # Backup script
├── sync.sh             # Sync script
├── zshrc               # Zsh configuration
├── npmrc               # npm configuration
├── gitconfig           # Git configuration
├── requirements.txt    # Python packages
└── Brewfile           # Homebrew packages (optional)
```

## 🐛 Troubleshooting

### "command not found" after installing npm packages
```bash
source ~/.zshrc
# or restart your terminal
```

### Permission denied when installing npm packages
```bash
npm config set prefix '~/.npm-global'
source ~/.zshrc
```

### Python packages not found
```bash
python3 -m pip install --user -r requirements.txt
```

### Claude Code authentication
```bash
claude
# Follow the prompts to authenticate
```

## ✅ Verification

After installation, verify everything is working:

```bash
node --version      # Should show v22.x.x
npm --version       # Should show 10.x.x
python3 --version   # Should show 3.9.x or higher
git --version       # Should show git version
claude --version    # Should show 2.x.x
echo $PATH          # Should include .npm-global/bin
```

## 🔐 Security Notes

- **DO NOT** commit sensitive information (API keys, passwords, tokens)
- The `.gitconfig` template has placeholders - update with your info
- Consider using SSH keys for GitHub authentication

## 📚 Additional Resources

- [Zsh Documentation](https://zsh.sourceforge.io/)
- [npm Documentation](https://docs.npmjs.com/)
- [Git Documentation](https://git-scm.com/doc)
- [Claude Code](https://www.anthropic.com/)

## 🤝 Contributing

This is a personal dotfiles repo, but feel free to fork and customize for your own use!

## 📄 License

MIT License - Use freely!

---

**Last Updated**: October 19, 2025
**Maintained by**: Safi (safiaullahasra@gmail.com)

