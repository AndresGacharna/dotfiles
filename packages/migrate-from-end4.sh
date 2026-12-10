#!/usr/bin/env bash
# Una sola vez: quita los metapaquetes illogical-impulse-* sin desinstalar nada real.
# Marca sus dependencias como instaladas explícitamente y borra solo los metapaquetes.
# quickshell/microtex/bibata se quedan instalados (sus PKGBUILD están en pkgbuilds/).
set -euo pipefail
metas=(audio backlight basic fonts-themes hyprland kde portal python screencapture toolkit widgets)
pkgs=(); for m in "${metas[@]}"; do pacman -Q "illogical-impulse-$m" &>/dev/null && pkgs+=("illogical-impulse-$m"); done
[[ ${#pkgs[@]} -eq 0 ]] && { echo "Nada que migrar."; exit 0; }
deps=$(pacman -Qi "${pkgs[@]}" | sed -n 's/^Depends On *: //p' | tr ' ' '\n' | sed 's/[<>=].*//' | grep -v -e '^None$' -e '^$' | sort -u)
sudo pacman -D --asexplicit $(for p in $deps; do pacman -Q "$p" &>/dev/null && echo "$p"; done)
sudo pacman -Rdd "${pkgs[@]}"
