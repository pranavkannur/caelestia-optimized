#!/bin/bash

# --- 🚀 Personal Dotfiles Setup for ASUS / Arch Linux ---

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

echo "🐧 Setting up dotfiles for this device..."

# --- 🛠️ Helper Functions ---

backup_file() {
    local target="$1"
    if [ -e "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "📦 Backing up $(basename "$target") to $BACKUP_DIR"
        mv "$target" "$BACKUP_DIR/"
    fi
}

link_file() {
    local source="$1"
    local target="$2"
    backup_file "$target"
    mkdir -p "$(dirname "$target")"
    ln -sf "$source" "$target"
    echo "🔗 Linked $source -> $target"
}

# --- 🏁 Main Deployment ---

echo "🚚 Deploying configurations..."

# Link .config files
for config_item in "$DOTFILES_DIR/.config"/*; do
    link_file "$config_item" "$HOME/.config/$(basename "$config_item")"
done

# Link home dotfiles
link_file "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"

echo "✅ Deployment complete! Your system is now synced with these dotfiles."
