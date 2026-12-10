#!/usr/bin/env bash
# Copia la config de sistema (necesita sudo) y la aplica sin reiniciar.
set -euo pipefail
cd "$(dirname "$0")"
for f in etc/systemd/zram-generator.conf etc/sysctl.d/99-swappiness.conf etc/tmpfiles.d/disable-zswap.conf etc/tlp.d/01-dotfiles.conf; do
    sudo install -Dm644 "$f" "/$f" && echo "instalado: /$f"
done
echo 0 | sudo tee /sys/module/zswap/parameters/enabled >/dev/null      # zswap off ya
sudo sysctl --system >/dev/null                                       # swappiness etc. ya
sudo systemctl daemon-reload
sudo systemctl restart systemd-zram-setup@zram0.service               # zram con el tamaño nuevo
swapon --show

# TLP (batería). Pide los paquetes si faltan; enmascara systemd-rfkill como indica TLP.
if ! pacman -Q tlp &>/dev/null; then sudo pacman -S --needed tlp tlp-rdw; fi
sudo systemctl mask systemd-rfkill.service systemd-rfkill.socket
sudo systemctl enable --now tlp.service
sudo tlp start >/dev/null && tlp-stat -s | sed -n '/+++ TLP Status/,/^$/p'
