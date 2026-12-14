#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CALAMARES_REPO="/mnt/HDD/Lumina_Linux/pacman/calamares/repo/lumina-local.db.tar.gz"

if [ ! -f "$CALAMARES_REPO" ]; then
    echo "[ERROR] No se encontró el repositorio local de Calamares ($CALAMARES_REPO)."
    echo "Compila Calamares primero contra el snapshot actual ejecutando:"
    echo "  /mnt/HDD/Lumina_Linux/pacman/calamares/build-calamares.sh"
    exit 1
fi

sudo rm -rf "$SCRIPT_DIR/work"
sudo rm -f "$SCRIPT_DIR/out/"*
sudo mkarchiso -v -w "$SCRIPT_DIR/work" -o "$SCRIPT_DIR/out" "$SCRIPT_DIR/lumina/"
