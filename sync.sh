#!/usr/bin/env bash
# Guarda los cambios en GitHub. Como todo son symlinks, editas tus archivos de siempre
# y aquí solo se hace commit + push.   ~/dotfiles/sync.sh "lo que cambié"
set -euo pipefail
cd "$(dirname "$0")"
git add -A
if git diff --cached --quiet; then echo "Sin cambios."; exit 0; fi
git commit -m "${1:-sync $(date '+%Y-%m-%d %H:%M')}"
git push
