#!/usr/bin/env bash
set -e

PACKAGES=()

check_and_queue() {
    local cmd="$1"
    local pkg="${2:-$1}"
    if command -v "$cmd" >/dev/null 2>&1; then
        echo "[OK] $cmd is already installed."
    else
        echo "[INSTALL] Queuing $pkg..."
        PACKAGES+=("$pkg")
    fi
}

check_and_queue "git"
check_and_queue "rg" "ripgrep"
check_and_queue "tmux"
check_and_queue "unzip"
check_and_queue "make" "build-essential"

if [[ ${#PACKAGES[@]} -gt 0 ]]; then
    sudo apt-get install -y "${PACKAGES[@]}"
fi

