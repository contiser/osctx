#!/bin/bash

SNIPPET_FILE=".bashrc.snippet"
TARGET_FILE="$HOME/.bashrc"

# 1. Detect Package Manager and Install Dependencies
echo "Checking dependencies..."

if command -v dnf &> /dev/null; then
    echo "dnf found. Installing yq and fzf..."
    sudo dnf install -y yq fzf
elif command -v apt &> /dev/null; then
    echo "apt found. Installing yq and fzf..."
    sudo apt update && sudo apt install -y yq fzf
else
    echo "Error: Neither dnf nor apt was found. Please install 'yq' and 'fzf' manually."
    exit 1
fi

# 2. Check if the snippet file exists
if [ ! -f "$SNIPPET_FILE" ]; then
    echo "Error: $SNIPPET_FILE not found in current directory."
    exit 1
fi

# 3. Append snippet to .bashrc (if not already present)
if grep -q "osctx()" "$TARGET_FILE"; then
    echo "Snippet 'osctx' already exists in $TARGET_FILE. Skipping append."
else
    echo "Appending snippet to $TARGET_FILE..."
    # Use printf to ensure clean line breaks
    printf "\n# OpenStack Cloud Selector Snippet\n" >> "$TARGET_FILE"
    cat "$SNIPPET_FILE" >> "$TARGET_FILE"
    echo "Successfully appended!"
fi

echo "----------------------------------------------------------------"
echo "Setup complete. Please run the following command to activate:"
echo "source ~/.bashrc"
echo "----------------------------------------------------------------"
