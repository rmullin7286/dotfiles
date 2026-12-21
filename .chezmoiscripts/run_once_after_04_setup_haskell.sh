#!/usr/bin/env sh
set -eu

# ~/.ghcup/env isn't sourced yet on a fresh machine
export PATH="$HOME/.ghcup/bin:$HOME/.cabal/bin:$HOME/.local/bin:$PATH"

ghcup install ghc recommended --set
ghcup install cabal recommended --set
ghcup install hls recommended --set

cabal update
cabal install --overwrite-policy=always \
    hoogle \
    fast-tags \
    cabal-gild
hoogle generate
