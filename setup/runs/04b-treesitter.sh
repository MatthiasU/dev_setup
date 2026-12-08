#!/usr/bin/env bash
set -e

if command -v tree-sitter >/dev/null 2>&1; then
    echo "[OK] tree-sitter is already installed ($(tree-sitter --version))."
    exit 0
fi

echo "[INSTALL] Installing latest tree-sitter CLI..."
ARCH=$(uname -m)
if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    TS_ARCHIVE="tree-sitter-cli-linux-arm64.zip"
else
    TS_ARCHIVE="tree-sitter-cli-linux-x64.zip"
fi

# Note: unzip and build-essential (C/C++ compiler needed by nvim-treesitter) are installed in 01-base.sh
curl -fLO "https://github.com/tree-sitter/tree-sitter/releases/latest/download/${TS_ARCHIVE}"
unzip -o "${TS_ARCHIVE}"
sudo mv tree-sitter /usr/local/bin/tree-sitter
sudo chmod +x /usr/local/bin/tree-sitter
rm -f "${TS_ARCHIVE}"

echo "[OK] Installed $(tree-sitter --version)"

