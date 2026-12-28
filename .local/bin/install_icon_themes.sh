#!/bin/sh
# Installs the light and dark Modus icon themes to ~/.icons. They are too many files for
# git, so they are attached to a release of the dotfiles repo.
#
# To make them again instead: install Oomox (flatpak install flathub
# com.github.themix_project.Oomox), open ~/.config/oomox/colors/modus-operandi and
# modus-vivendi, and export the icons (Papirus style).
set -e
url="https://github.com/miikanissi/dotfiles/releases/download/icons-v1/modus-icons.tar.xz"
sum="a18c7a80163afd349f262dec821b195e97545edbfdecb947acb676d7bc374e42"
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
curl -fL -o "$tmp" "$url"
echo "$sum  $tmp" | sha256sum -c -
mkdir -p "${1:-$HOME/.icons}"
tar -xJf "$tmp" -C "${1:-$HOME/.icons}"
echo "Icon themes installed in ${1:-$HOME/.icons}"
