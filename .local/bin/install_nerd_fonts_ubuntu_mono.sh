#!/usr/bin/env bash
# Installs the Ubuntu and Ubuntu Mono Nerd Fonts to ~/.local/share/fonts
set -euo pipefail

version=v3.3.0
fonts=~/.local/share/fonts
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$fonts"
for font in UbuntuMono Ubuntu; do
    curl -fL -o "$tmp/$font.zip" "https://github.com/ryanoasis/nerd-fonts/releases/download/$version/$font.zip"
    unzip -qo "$tmp/$font.zip" '*.ttf' -d "$fonts"
done
fc-cache -f
