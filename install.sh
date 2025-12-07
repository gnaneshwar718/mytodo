#!/usr/bin/env bash

# Detect OS (Linux, macOS, Windows Git Bash)
OS="$(uname -s)"

INSTALL_DIR="$HOME/.local/bin"

echo "Installing mytodo into: $INSTALL_DIR"

# Create folder if missing
mkdir -p "$INSTALL_DIR"

# Copy the program
cp bin/mytodo "$INSTALL_DIR/mytodo"
chmod +x "$INSTALL_DIR/mytodo"

echo "Installed mytodo"

# Ensure PATH contains ~/.local/bin
if ! echo "$PATH" | grep -q "$HOME/.local/bin"; then
    echo "" >> "$HOME/.bashrc"
    echo "# Added by mytodo installer" >> "$HOME/.bashrc"
    echo "export PATH=\"\$HOME/.local/bin:\$PATH\"" >> "$HOME/.bashrc"

    echo "Added ~/.local/bin to PATH (restart terminal!)"
fi

echo ""
echo "Installation complete!"
echo "Run the command now:"
echo "   mytodo"
