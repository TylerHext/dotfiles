#!/bin/bash

# Dotfiles setup script
# Creates symlinks from this repo to the appropriate config locations

DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "Setting up dotfiles from $DOTFILES_DIR"

# Backup existing configs
backup_if_exists() {
    if [ -e "$1" ] && [ ! -L "$1" ]; then
        echo "Backing up existing $1 to $1.backup"
        mv "$1" "$1.backup"
    fi
}

# Create symlink
create_symlink() {
    local source="$1"
    local target="$2"

    # Create parent directory if it doesn't exist
    mkdir -p "$(dirname "$target")"

    # Backup existing file/directory
    backup_if_exists "$target"

    # Remove existing symlink if it exists
    if [ -L "$target" ]; then
        rm "$target"
    fi

    # Create symlink
    ln -s "$source" "$target"
    echo "Created symlink: $target -> $source"
}

# Neovim config
create_symlink "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# i3 config
create_symlink "$DOTFILES_DIR/i3" "$HOME/.config/i3"

# Tmux config
create_symlink "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"

echo ""
echo "Dotfiles setup complete!"
echo "Any existing configs have been backed up with .backup extension"
