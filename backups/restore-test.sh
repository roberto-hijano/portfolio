#!/usr/bin/env bash
set -euo pipefail

source /etc/hospit/restic.env

RESTORE_DIR="/tmp/restic-restore-test"
rm -rf "$RESTORE_DIR"
mkdir -p "$RESTORE_DIR"

restic restore latest --target "$RESTORE_DIR"
echo "Restauración de prueba completada en $RESTORE_DIR"
ls -la "$RESTORE_DIR"
