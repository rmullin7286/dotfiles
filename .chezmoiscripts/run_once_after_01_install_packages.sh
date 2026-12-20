#!/usr/bin/env sh
set -eu

paru -S --needed --noconfirm --skipreview --sudoloop \
    neovim \
    xdg-user-dirs \
    ghcup-hs-bin
