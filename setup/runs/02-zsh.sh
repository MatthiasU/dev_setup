#!/usr/bin/env bash
set -e

if command -v zsh >/dev/null 2>&1; then
    echo "[OK] zsh is already installed."
else
    echo "[INSTALL] Installing zsh..."
    sudo apt-get install -y zsh
fi

# Install Oh My Zsh for rich colors and git prompt
if [[ -d "$HOME/.oh-my-zsh" ]]; then
    echo "[OK] Oh My Zsh is already installed."
else
    echo "[INSTALL] Installing Oh My Zsh..."
    RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Ensure truecolor support and colorized ls/grep aliases in ~/.zshrc
if ! grep -q "COLORTERM=truecolor" "$HOME/.zshrc" 2>/dev/null; then
    cat << 'EOF' >> "$HOME/.zshrc"

# Colorized terminal & aliases
export TERM="xterm-256color"
export COLORTERM="truecolor"
alias ls='ls --color=auto'
alias grep='grep --color=auto'
EOF
    echo "[CONFIG] Added color settings to ~/.zshrc"
else
    echo "[OK] Color settings already present in ~/.zshrc"
fi

# Set Zsh as default shell using $(id -un) instead of $USER
TARGET_USER="$(id -un)"
CURRENT_SHELL=$(getent passwd "$TARGET_USER" | cut -d: -f7)
ZSH_PATH=$(command -v zsh)
if [[ "$CURRENT_SHELL" != "$ZSH_PATH" ]]; then
    echo "[CONFIG] Changing default shell to $ZSH_PATH for $TARGET_USER..."
    sudo chsh -s "$ZSH_PATH" "$TARGET_USER"
else
    echo "[OK] Default shell is already zsh."
fi

