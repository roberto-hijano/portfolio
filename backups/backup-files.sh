#!/usr/bin/env bash
set -euo pipefail

source /etc/hospit/restic.env

BACKUP_DIRS=("/etc" "/var/www/hospit-citas")

restic backup \
  --exclude='/var/www/hospit-citas/vendor' \
  --exclude='/var/www/hospit-citas/node_modules' \
  --tag "$(hostname -s)" \
  "${BACKUP_DIRS[@]}"

restic forget \
  --keep-daily 7 \
  --keep-weekly 4 \
  --keep-monthly 6 \
  --prune
