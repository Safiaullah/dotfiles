# 🚀 Push Dotfiles to GitHub

## Step 1: Create a New Repository on GitHub

1. Go to [GitHub](https://github.com/) and sign in
2. Click the **+** icon in the top right → **New repository**
3. Name it: `dotfiles`
4. Description: "My macOS development environment configuration"
5. Choose **Public** or **Private** (your choice)
6. **DO NOT** initialize with README, .gitignore, or license (we already have these)
7. Click **Create repository**

## Step 2: Link and Push to GitHub

After creating the repository, GitHub will show you commands. Use these:

```bash
cd ~/dotfiles

# Add the remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/dotfiles.git

# OR if you prefer SSH (recommended):
# git remote add origin git@github.com:YOUR_USERNAME/dotfiles.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 3: Verify

Visit your repository at: `https://github.com/YOUR_USERNAME/dotfiles`

You should see all your dotfiles! 🎉

## Using on Your New MacBook

### Quick Install (on new Mac):

```bash
# 1. Install Xcode Command Line Tools first
xcode-select --install

# 2. Clone your dotfiles
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles

# 3. Run the install script
cd ~/dotfiles
bash install.sh
```

That's it! Your new Mac will be set up with all your configurations.

## Alternative: Use HTTPS with Token

If you don't have SSH keys set up yet, you can use HTTPS with a Personal Access Token:

1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token with `repo` scope
3. Use the token as your password when pushing

## SSH Keys Setup (Recommended)

If you want to use SSH (more secure, no password needed):

```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "safiaullahasra@gmail.com"

# Start ssh-agent
eval "$(ssh-agent -s)"

# Add key to ssh-agent
ssh-add ~/.ssh/id_ed25519

# Copy public key to clipboard
cat ~/.ssh/id_ed25519.pub | pbcopy

# Add to GitHub:
# Go to: https://github.com/settings/keys
# Click "New SSH key"
# Paste the key and save
```

Then you can use the SSH remote URL instead of HTTPS.

## Updating Dotfiles

When you make changes to your config files:

```bash
cd ~/dotfiles

# Sync changes from home directory
bash sync.sh

# Commit and push
git add -A
git commit -m "Update configurations"
git push
```

## Tips

- Keep your dotfiles repository updated whenever you make system changes
- Star or fork other people's dotfiles repos for inspiration
- Never commit sensitive information (API keys, passwords, tokens)
- The `.gitignore` file already excludes sensitive files like `.claude.json`

---

**Your Repository URL**: `https://github.com/YOUR_USERNAME/dotfiles`

Remember to replace `YOUR_USERNAME` with your actual GitHub username!

