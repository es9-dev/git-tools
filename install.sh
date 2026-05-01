#!/bin/bash

# Get the absolute path of the directory where this install script lives
REPO_ROOT=$(cd "$(dirname "$0")" && pwd)

echo "Setting up git-tools..."

# 1. Link the .gitalias file to global git config
echo "Linking .gitalias to global git config..."
git config --global include.path "$REPO_ROOT/.gitalias"

# 2. Add bin directories to the PATH in .bashrc (for Git Bash auto-discovery)
BASHRC="$HOME/.bashrc"
BIN_PATH="$REPO_ROOT/bin"

echo "Updating PATH in $BASHRC..."
touch "$BASHRC" # Ensure file exists

add_to_path() {
    if ! grep -q "$1" "$BASHRC"; then
        echo -e "\n# Added by git-tools\nexport PATH=\"\$PATH:$1\"" >> "$BASHRC"
        echo "Added $1 to PATH"
    else
        echo "$1 is already in PATH"
    fi
}

add_to_path "$BIN_PATH"

# 3. Ensure scripts are executable
echo "Setting executable permissions..."
chmod +x "$REPO_ROOT"/bin/* 2>/dev/null

echo "-------------------------------------------------------"
echo "Success! Please RESTART your Git Bash window."
echo "Test it with: git rb -l"
echo "-------------------------------------------------------"
