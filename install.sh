#!/bin/bash

set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Create dir if does not exist
mkdir -p "$HOME/.config/alacritty"

# Create backups
mkdir -p "$HOME/.backups"
cp "$HOME/.bashrc" "$HOME/.backups/.bashrc"
cp "$HOME/.tmux.conf" "$HOME/.backups/.tmux.conf"
cp "$HOME/.config/alacritty/alacritty.toml" "$HOME/.backups/alacritty.toml"

# Create symbolic links
ln -sfn "$DOTFILES/bash/.bashrc" "$HOME/.bashrc"
ln -sfn "$DOTFILES/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml"
ln -sfn "$DOTFILES/.tmux.conf" "$HOME/.tmux.conf"

echo "done"
