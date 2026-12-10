#!/usr/bin/env bash
# Instala dependencias: repos oficiales, AUR (yay) y los PKGBUILD propios (quickshell fijado a un commit, microtex, cursor bibata).
set -euo pipefail
cd "$(dirname "$0")"
list() { grep -v '^\s*#' "$1" | tr -s ' \n' '\n' | grep -v '^$'; }
sudo pacman -S --needed $(list pacman.txt)
command -v yay >/dev/null && yay -S --needed $(list aur.txt) || echo "Instala yay y corre: yay -S --needed \$(grep -v '^#' aur.txt)"
for d in pkgbuilds/*/; do (cd "$d" && makepkg -si --needed --noconfirm); done
