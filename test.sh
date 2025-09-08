#!/bin/bash

# Test script for GitHub Private Default Setup
# This script tests if the installation was successful

echo "🧪 Testing GitHub Private Default Setup"
echo "======================================="

# Test 1: Check if functions file exists
if [ -f "$HOME/.github_functions.sh" ]; then
    echo "✅ Functions file exists: $HOME/.github_functions.sh"
else
    echo "❌ Functions file not found: $HOME/.github_functions.sh"
    exit 1
fi

# Test 2: Check if functions file is executable
if [ -x "$HOME/.github_functions.sh" ]; then
    echo "✅ Functions file is executable"
else
    echo "❌ Functions file is not executable"
    exit 1
fi

# Test 3: Source the functions and test if they exist
source "$HOME/.github_functions.sh"

if command -v newrepo &> /dev/null; then
    echo "✅ newrepo function is available"
else
    echo "❌ newrepo function is not available"
    exit 1
fi

if command -v newpublic &> /dev/null; then
    echo "✅ newpublic function is available"
else
    echo "❌ newpublic function is not available"
    exit 1
fi

if command -v repo-visibility &> /dev/null; then
    echo "✅ repo-visibility function is available"
else
    echo "❌ repo-visibility function is not available"
    exit 1
fi

# Test 4: Check if GitHub CLI is available
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI is available"
else
    echo "❌ GitHub CLI is not available"
    exit 1
fi

# Test 5: Check if user is authenticated
if gh auth status &> /dev/null; then
    echo "✅ GitHub CLI is authenticated"
else
    echo "❌ GitHub CLI is not authenticated"
    echo "   Run: gh auth login"
    exit 1
fi

# Test 6: Check if gitignore template exists
if [ -f "$HOME/.github_gitignore_template" ]; then
    echo "✅ Gitignore template exists: $HOME/.github_gitignore_template"
else
    echo "❌ Gitignore template not found: $HOME/.github_gitignore_template"
    exit 1
fi

echo ""
echo "🎉 All tests passed! Your GitHub Private Default setup is working correctly."
echo ""
echo "Available commands:"
echo "  newrepo <name> [description]     - Create private repository"
echo "  newpublic <name> [description]   - Create public repository"
echo "  repo-visibility <private|public|internal> - Change repo visibility"
echo "  repo-info                        - Show current repo info"
echo "  list-repos                       - List your repositories"
echo ""
echo "Try it out:"
echo "  mkdir test-project && cd test-project"
echo "  echo '# Test Project' > README.md"
echo "  newrepo test-project 'A test project'"
