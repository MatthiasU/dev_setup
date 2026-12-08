#!/usr/bin/env bash
set -e

if command -v fzf >/dev/null 2>&1 || [[ -d "$HOME/.fzf" ]]; then
    echo "[OK] fzf is already installed."
else
    echo "[INSTALL] Installing fzf from GitHub..."
    git clone --depth 1 https://github.com/junegunn/fzf "$HOME/.fzf"
    "$HOME/.fzf/install" --all --no-fish
fi

