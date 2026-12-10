#!/usr/bin/env bash
# Instala los dotfiles con GNU Stow (symlinks desde ~/dotfiles/home/* hacia ~).
#   ./install.sh              solo enlaza la config
#   ./install.sh --packages   además instala dependencias (pacman, AUR, PKGBUILD propios)
# Se puede correr varias veces. Lo que ya existía y no es de este repo va a ~/.dotfiles-backup/<fecha>/.
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

[[ "${1:-}" == "--packages" ]] && "$DOT/packages/install-packages.sh"
command -v stow >/dev/null || { echo "Falta stow: sudo pacman -S stow"; exit 1; }

# Rutas que maneja cada paquete: ~/.config/<x>, ~/.local/bin/<x>, ~/.local/share/icons/<x>
targets() {
    local pkg="$1"
    find "$DOT/home/$pkg" -mindepth 2 -maxdepth 2 -path "*/.config/*"
    find "$DOT/home/$pkg" -mindepth 3 -maxdepth 3 -path "*/.local/bin/*"
    find "$DOT/home/$pkg" -mindepth 4 -maxdepth 4 -path "*/.local/share/icons/*"
}

for pkgdir in "$DOT"/home/*/; do
    pkg=$(basename "$pkgdir")
    while read -r src; do
        rel="${src#"$DOT/home/$pkg/"}"; dst="$HOME/$rel"
        # ya es un enlace hacia este repo: nada que hacer
        if [[ -L "$dst" && "$(readlink -f "$dst")" == "$DOT"/* ]]; then continue; fi
        if [[ -e "$dst" || -L "$dst" ]]; then
            mkdir -p "$BACKUP/$(dirname "$rel")"; mv "$dst" "$BACKUP/$rel"
            echo "respaldo: ~/$rel"
        fi
    done < <(targets "$pkg")
    mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/.local/share/icons"
    stow -d "$DOT/home" -t "$HOME" --restow "$pkg"
done

# Archivos generados: conservar los del respaldo (mismos colores que antes) o usar la semilla
seed() { # <ruta relativa a ~> <semilla>
    [[ -e "$HOME/$1" ]] && return
    if [[ -e "$BACKUP/$1" ]]; then cp "$BACKUP/$1" "$HOME/$1"; else cp "$DOT/defaults/$2" "$HOME/$1"; fi
}
seed .config/hypr/hyprland/colors.lua   hypr-colors.lua
seed .config/hypr/hyprlock/colors.conf  hyprlock-colors.conf
seed .config/fuzzel/fuzzel_theme.ini    fuzzel_theme.ini
for f in monitors.conf workspaces.conf; do [[ -e "$BACKUP/.config/hypr/$f" && ! -e "$HOME/.config/hypr/$f" ]] && cp "$BACKUP/.config/hypr/$f" "$HOME/.config/hypr/$f"; done
[[ -e "$BACKUP/.config/fish/fish_variables" && ! -e "$HOME/.config/fish/fish_variables" ]] && cp "$BACKUP/.config/fish/fish_variables" "$HOME/.config/fish/"

# Tema: el último usado, o material (colores del fondo) la primera vez
"$HOME/.local/bin/theme" "$(cat "${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles/theme" 2>/dev/null || echo material)"
echo "Listo. Respaldo (si hubo): $BACKUP"
