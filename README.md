# GitHub Private Default Setup

🔒 **Make GitHub CLI default to private repositories** with convenient functions for secure repository management.

## 🚀 Quick Start

```bash
# Clone this repository
git clone https://github.com/james-tempus/github-private-default.git
cd github-private-default

# Run the installation script
./install.sh
```

## ✨ Features

### 🔐 **Private by Default**
- All new repositories are created as **private** by default
- No more accidental public code exposure
- Easy to make public later when needed

### 🛠️ **Convenient Functions**
- `newrepo` - Create private repositories with optional descriptions
- `newpublic` - Create public repositories when needed
- `repo-visibility` - Change repository visibility
- `repo-info` - Show current repository information
- `list-repos` - List your repositories

### 📁 **Smart Git Setup**
- Automatically initializes Git repository
- Adds remote origin
- Pushes all files to GitHub
- Sets up branch tracking

## 📋 Prerequisites

- **GitHub CLI** installed and authenticated
- **Git** installed
- **Bash** or **Zsh** shell

### Install GitHub CLI

**macOS:**
```bash
brew install gh
```

**Linux:**
```bash
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update
sudo apt install gh
```

**Windows:**
Download from [GitHub CLI releases](https://github.com/cli/cli/releases)

### Authenticate with GitHub

```bash
gh auth login
```

## 🎯 Usage Examples

### Create Private Repository
```bash
# Basic usage
newrepo my-awesome-project

# With description
newrepo my-awesome-project "An awesome project that does amazing things"

# Alternative command
newprivate my-awesome-project "Description"
```

### Create Public Repository
```bash
# When you need a public repository
newpublic open-source-lib "Open source library for everyone"
```

### Change Repository Visibility
```bash
# Make current repository public
repo-visibility public

# Make current repository private
repo-visibility private

# Make current repository internal (for organizations)
repo-visibility internal
```

### Repository Management
```bash
# Show current repository info
repo-info

# List your repositories
list-repos
```

## 🔧 What the Installation Does

1. **Creates Functions File** (`~/.github_functions.sh`)
   - Contains all the repository management functions
   - Automatically loaded in new terminal sessions

2. **Updates Shell Configuration**
   - Adds source line to `.zshrc` or `.bashrc`
   - Functions available immediately after restart

3. **Creates Gitignore Template** (`~/.github_gitignore_template`)
   - Comprehensive .gitignore for common project types
   - Copy to your projects: `cp ~/.github_gitignore_template .gitignore`

## 📁 File Structure

```
github-private-default/
├── install.sh              # Installation script
├── README.md               # This file
└── .gitignore              # Git ignore for this repo
```

## 🛡️ Security Benefits

- ✅ **No Accidental Public Repos** - All repositories start private
- ✅ **Full Control** - Easy to change visibility when needed
- ✅ **Consistent Workflow** - Same commands every time
- ✅ **Professional Setup** - Proper Git configuration

## 🔄 Workflow Examples

### New Project Setup
```bash
# 1. Create project directory
mkdir my-new-project
cd my-new-project

# 2. Add your files
echo "# My Project" > README.md
# ... add more files ...

# 3. Create private repository
newrepo my-new-project "Description of my project"

# 4. Done! Repository is created and pushed
```

### Open Source Project
```bash
# 1. Create project
mkdir open-source-tool
cd open-source-tool

# 2. Add files
# ... add your code ...

# 3. Create public repository
newpublic open-source-tool "Open source tool for developers"

# 4. Repository is public and ready to share
```

### Change Existing Repository
```bash
# Make a private repository public
repo-visibility public

# Or make a public repository private
repo-visibility private
```

## 🐛 Troubleshooting

### Functions Not Available
```bash
# Reload the functions
source ~/.github_functions.sh

# Or restart your terminal
```

### GitHub CLI Not Authenticated
```bash
# Re-authenticate
gh auth login
```

### Shell Not Supported
If your shell isn't supported, manually add this line to your shell configuration:
```bash
source ~/.github_functions.sh
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes
4. Commit: `git commit -m "Add feature"`
5. Push: `git push origin feature-name`
6. Create a Pull Request

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [GitHub CLI](https://cli.github.com/) for the amazing command-line tool
- The open source community for inspiration

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/james-tempus/github-private-default/issues)
- **Discussions**: [GitHub Discussions](https://github.com/james-tempus/github-private-default/discussions)

---

**Made with ❤️ for developers who value privacy and security**
