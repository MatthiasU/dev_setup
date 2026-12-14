#!/usr/bin/env bash
set -e

DOTFILES_REPO="https://github.com/MatthiasU/dotfiles.git"
DOTFILES_DIR="$HOME/.dotfiles"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

# 1. Clone or update the dotfiles repository
if [[ -d "$DOTFILES_DIR/.git" ]]; then
    echo "[OK] Dotfiles repo already cloned. Pulling latest changes..."
    git -C "$DOTFILES_DIR" pull --ff-only
else
    echo "[INSTALL] Cloning $DOTFILES_REPO into $DOTFILES_DIR..."
    git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
fi

# 2. Explicitly map repo paths to Linux destinations (no stow; repo does not mirror $HOME)
link_item() {
    local src="$1"
    local dest="$2"

    if [[ ! -e "$src" ]]; then
        echo "[WARN] Source not found, skipping: $src"
        return 0
    fi

    if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then
        echo "[OK] $dest -> $src"
        return 0
    fi

    mkdir -p "$(dirname "$dest")"

    # Back up any existing non-symlink file/dir before linking
    if [[ -e "$dest" && ! -L "$dest" ]]; then
        local backup="${dest}.bak"
        if [[ -e "$backup" ]]; then
            backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
        fi
        mv "$dest" "$backup"
        echo "[BACKUP] Moved existing $dest to $backup"
    fi

    ln -sfn "$src" "$dest"
    echo "[LINK] $dest -> $src"
}

echo "[CONFIG] Linking dotfiles..."
link_item "$DOTFILES_DIR/config/nvim" "$CONFIG_DIR/nvim"
link_item "$DOTFILES_DIR/config/tmux/.tmux.conf" "$HOME/.tmux.conf"
link_item "$DOTFILES_DIR/config/git/gitconfig" "$HOME/.gitconfig"
link_item "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc"
link_item "$DOTFILES_DIR/.editorconfig" "$HOME/.editorconfig"
link_item "$DOTFILES_DIR/config/shell/zshrc" "$CONFIG_DIR/shell/zshrc"

if [[ -n "${XDG_CONFIG_HOME:-}" ]]; then
    LAZYGIT_CONFIG_DIR="$XDG_CONFIG_HOME/lazygit"
elif [[ "$(uname -s)" == "Darwin" ]]; then
    LAZYGIT_CONFIG_DIR="$HOME/Library/Application Support/lazygit"
else
    LAZYGIT_CONFIG_DIR="$CONFIG_DIR/lazygit"
fi
link_item "$DOTFILES_DIR/config/lazygit/config.yml" "$LAZYGIT_CONFIG_DIR/config.yml"

# Source shell aliases from ~/.zshrc instead of replacing the Oh My Zsh config from 02-zsh.sh
# (.zprofile and config/ghostty are skipped as they are macOS-specific)
if ! grep -qF 'shell/zshrc' "$HOME/.zshrc" 2>/dev/null; then
    cat << 'EOF' >> "$HOME/.zshrc"

# Dotfiles shell config
export EDITOR="nvim"
export VISUAL="nvim"
[[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/shell/zshrc" ]] && source "${XDG_CONFIG_HOME:-$HOME/.config}/shell/zshrc"
EOF
    echo "[CONFIG] Sourced $CONFIG_DIR/shell/zshrc in ~/.zshrc"
else
    echo "[OK] $CONFIG_DIR/shell/zshrc already sourced in ~/.zshrc"
fi
