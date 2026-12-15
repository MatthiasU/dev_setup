#!/usr/bin/env bash
set -e

export PATH="$HOME/.local/bin:$PATH"

if command -v lazygit >/dev/null 2>&1; then
    echo "[OK] lazygit is already installed ($(lazygit --version))."
else
    echo "[INSTALL] Installing latest lazygit..."
    curl -fsSL https://raw.githubusercontent.com/jesseduffield/lazygit/HEAD/install.sh | sh
    echo "[OK] Installed $(lazygit --version)"
fi

if ! grep -qE '^[[:space:]]*export[[:space:]]+PATH=.*\.local/bin' "$HOME/.zshrc" 2>/dev/null; then
    cat << 'EOF' >> "$HOME/.zshrc"

# User local binaries (e.g., lazygit)
export PATH="$HOME/.local/bin:$PATH"
EOF
    echo "[CONFIG] Added ~/.local/bin to PATH in ~/.zshrc"
else
    echo "[OK] ~/.local/bin already in ~/.zshrc"
fi
