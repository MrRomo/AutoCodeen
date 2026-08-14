#!/bin/bash

# Codeen Startup Configuration Script
# This script configures your shell profile to source the Codeen app management functions

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODEEN_SOURCE="source \"\$HOME/code/codeen/codeen.sh\""
CODEEN_COMMENT="# Codeen App Management Functions"

setup_shell() {
  local shell_config="$1"
  local shell_name="$2"

  if [ ! -f "$shell_config" ]; then
    echo "Creating $shell_config..."
    touch "$shell_config"
  fi

  # Check if already configured
  if grep -q "codeen.sh" "$shell_config"; then
    echo "✓ Codeen is already configured in $shell_name"
    return 0
  fi

  echo "Configuring $shell_name..."
  {
    echo ""
    echo "$CODEEN_COMMENT"
    echo "$CODEEN_SOURCE"
  } >> "$shell_config"

  echo "✓ Added Codeen source to $shell_config"
}

echo "🚀 Codeen Startup Configuration"
echo "==============================="
echo ""
echo "Script location: $SCRIPT_DIR"
echo "Codeen source: $CODEEN_SOURCE"
echo ""

# Configure bash
if [ -f "$HOME/.bashrc" ] || [ -d "$HOME" ]; then
  setup_shell "$HOME/.bashrc" "bashrc"
fi

# Configure zsh
if [ -f "$HOME/.zshrc" ] || [ -d "$HOME" ]; then
  setup_shell "$HOME/.zshrc" "zshrc"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "To activate immediately, run:"
echo "  source ~/.bashrc    # for bash"
echo "  source ~/.zshrc     # for zsh"
