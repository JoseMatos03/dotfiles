#!/bin/bash

set -e

DOTFILES="$HOME/dotfiles"

echo "🔧 Installing dotfiles..."

# Install stow if missing
if ! command -v stow &> /dev/null; then
  echo "Installing stow..."
  sudo dnf install -y stow
fi

cd "$DOTFILES"

# Stow each package
packages=(ghostty nvim btop zsh starship)
for pkg in "${packages[@]}"; do
  if [ -d "$DOTFILES/$pkg" ]; then
    echo "Stowing $pkg..."
    stow --restow "$pkg"
  fi
done

# keyd — needs sudo since it lives in /etc
if [ -f "$DOTFILES/keyd/default.conf" ]; then
  echo "Installing keyd config..."
  sudo mkdir -p /etc/keyd
  sudo cp "$DOTFILES/keyd/default.conf" /etc/keyd/default.conf
  sudo systemctl enable --now keyd
  sudo keyd reload
fi

echo "✅ Done! Restart your terminal for all changes to take effect."