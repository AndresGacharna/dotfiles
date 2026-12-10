#!/usr/bin/env bash
# Copia la config de sistema (necesita sudo) y la aplica sin reiniciar.
set -euo pipefail
cd "$(dirname "$0")"
for f in etc/systemd/zram-generator.conf etc/sysctl.d/99-swappiness.conf etc/tmpfiles.d/disable-zswap.conf; do
    sudo install -Dm644 "$f" "/$f" && echo "instalado: /$f"
done
echo 0 | sudo tee /sys/module/zswap/parameters/enabled >/dev/null      # zswap off ya
sudo sysctl --system >/dev/null                                       # swappiness etc. ya
sudo systemctl daemon-reload
sudo systemctl restart systemd-zram-setup@zram0.service               # zram con el tamaño nuevo
swapon --show
