#!/usr/bin/env sh
set -eu

# Installs paru as the AUR package manager
# (and later scripts will just run paru)
if command -v paru >/dev/null 2>&1; then
    echo "paru already installed. Skipping."
    exit 0
fi

sudo pacman -S --needed --noconfirm git base-devel

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

git clone https://aur.archlinux.org/paru.git "$TMP"

cd "$TMP"

makepkg -si --noconfirm
