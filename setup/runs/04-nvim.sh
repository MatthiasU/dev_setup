#!/usr/bin/env bash
set -e

if command -v nvim >/dev/null 2>&1; then
    echo "[OK] neovim is already installed ($(nvim --version | head -n1))."
    exit 0
fi

echo "[INSTALL] Installing latest Neovim..."
ARCH=$(uname -m)
if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    NVIM_ARCHIVE="nvim-linux-arm64.tar.gz"
    NVIM_DIR="nvim-linux-arm64"
else
    NVIM_ARCHIVE="nvim-linux-x86_64.tar.gz"
    NVIM_DIR="nvim-linux-x86_64"
fi

curl -fLO "https://github.com/neovim/neovim/releases/latest/download/{$NVIM_ARCHIVE}"
sudo rm -rf "/opt/${NVIM_DIR}"
sudo tar -C /opt -xzf "${NVIM_ARCHIVE}"
sudo ln -sf "/opt/${NVIM_DIR}/bin/nvim" /usr/local/bin/nvim
rm -f "${NVIM_ARCHIVE}"

echo "[OK] Installed $(nvim --version | head -n1)"

