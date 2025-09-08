#!/bin/bash

# GitHub Private Default Setup
# This script sets up GitHub CLI to default to private repositories
# and provides convenient functions for creating private repos

set -e

echo "🚀 Setting up GitHub CLI for Private Repositories by Default"
echo "=============================================================="

# Check if GitHub CLI is installed
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) is not installed."
    echo "Please install it first:"
    echo "  macOS: brew install gh"
    echo "  Linux: https://cli.github.com/manual/installation"
    echo "  Windows: https://cli.github.com/manual/installation"
    exit 1
fi

echo "✅ GitHub CLI is installed"

# Check if user is authenticated
if ! gh auth status &> /dev/null; then
    echo "❌ You are not authenticated with GitHub CLI."
    echo "Please run: gh auth login"
    exit 1
fi

echo "✅ GitHub CLI is authenticated"

# Detect shell
SHELL_NAME=$(basename "$SHELL")
SHELL_CONFIG=""

case "$SHELL_NAME" in
    "zsh")
        SHELL_CONFIG="$HOME/.zshrc"
        ;;
    "bash")
        SHELL_CONFIG="$HOME/.bashrc"
        ;;
    "fish")
        SHELL_CONFIG="$HOME/.config/fish/config.fish"
        ;;
    *)
        echo "⚠️  Unsupported shell: $SHELL_NAME"
        echo "Please manually add the source line to your shell configuration file"
        SHELL_CONFIG=""
        ;;
esac

# Create the functions file
FUNCTIONS_FILE="$HOME/.github_functions.sh"

echo "📝 Creating GitHub functions file at $FUNCTIONS_FILE"

cat > "$FUNCTIONS_FILE" << 'EOF'
#!/bin/bash

# GitHub CLI functions for private repositories
# This file provides convenient functions for creating private GitHub repositories

newrepo() {
    if [ $# -eq 0 ]; then
        echo "Usage: newrepo <repo-name> [description]"
        echo "Example: newrepo my-project 'My awesome project'"
        return 1
    fi
    
    local repo_name="$1"
    local description="${2:-}"
    
    if [ -n "$description" ]; then
        gh repo create "$repo_name" --private --description "$description" --source=. --remote=origin --push
    else
        gh repo create "$repo_name" --private --source=. --remote=origin --push
    fi
}

# Alias for quick private repo creation
alias newprivate="newrepo"

# Function to create a public repository (when needed)
newpublic() {
    if [ $# -eq 0 ]; then
        echo "Usage: newpublic <repo-name> [description]"
        echo "Example: newpublic my-open-source-project 'Open source project'"
        return 1
    fi
    
    local repo_name="$1"
    local description="${2:-}"
    
    if [ -n "$description" ]; then
        gh repo create "$repo_name" --public --description "$description" --source=. --remote=origin --push
    else
        gh repo create "$repo_name" --public --source=. --remote=origin --push
    fi
}

# Function to change repository visibility
repo-visibility() {
    if [ $# -eq 0 ]; then
        echo "Usage: repo-visibility <private|public|internal>"
        echo "Example: repo-visibility public"
        return 1
    fi
    
    local visibility="$1"
    
    case "$visibility" in
        "private"|"public"|"internal")
            gh repo edit --visibility "$visibility" --accept-visibility-change-consequences
            echo "✅ Repository visibility changed to $visibility"
            ;;
        *)
            echo "❌ Invalid visibility. Use: private, public, or internal"
            return 1
            ;;
    esac
}

# Function to show repository info
repo-info() {
    gh repo view
}

# Function to list all repositories
list-repos() {
    gh repo list --limit 50
}
EOF

chmod +x "$FUNCTIONS_FILE"
echo "✅ Functions file created and made executable"

# Add source line to shell configuration
if [ -n "$SHELL_CONFIG" ]; then
    echo "📝 Adding source line to $SHELL_CONFIG"
    
    # Check if source line already exists
    if ! grep -q "source ~/.github_functions.sh" "$SHELL_CONFIG" 2>/dev/null; then
        echo "" >> "$SHELL_CONFIG"
        echo "# GitHub Private Default Functions" >> "$SHELL_CONFIG"
        echo "source ~/.github_functions.sh" >> "$SHELL_CONFIG"
        echo "✅ Added source line to $SHELL_CONFIG"
    else
        echo "✅ Source line already exists in $SHELL_CONFIG"
    fi
fi

# Create a .gitignore template
GITIGNORE_FILE="$HOME/.github_gitignore_template"
echo "📝 Creating .gitignore template at $GITIGNORE_FILE"

cat > "$GITIGNORE_FILE" << 'EOF'
# Dependencies
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Production builds
build/
dist/

# Environment variables
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# IDE files
.vscode/
.idea/
*.swp
*.swo

# OS generated files
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
ehthumbs.db
Thumbs.db

# Logs
logs
*.log

# Runtime data
pids
*.pid
*.seed
*.pid.lock

# Coverage directory used by tools like istanbul
coverage/

# Temporary folders
tmp/
temp/
EOF

echo "✅ .gitignore template created"

echo ""
echo "🎉 Setup Complete!"
echo "=================="
echo ""
echo "Available commands:"
echo "  newrepo <name> [description]     - Create private repository"
echo "  newprivate <name> [description]  - Alias for newrepo"
echo "  newpublic <name> [description]   - Create public repository"
echo "  repo-visibility <private|public|internal> - Change repo visibility"
echo "  repo-info                        - Show current repo info"
echo "  list-repos                       - List your repositories"
echo ""
echo "Examples:"
echo "  newrepo my-project 'My awesome project'"
echo "  newpublic open-source-lib 'Open source library'"
echo "  repo-visibility public"
echo ""
echo "📁 Files created:"
echo "  - $FUNCTIONS_FILE"
echo "  - $GITIGNORE_FILE"
echo ""
echo "🔄 To use the new functions, either:"
echo "  1. Restart your terminal, or"
echo "  2. Run: source ~/.github_functions.sh"
echo ""
echo "📖 For more information, see the README.md file"
