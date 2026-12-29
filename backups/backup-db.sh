#!/usr/bin/env bash
set -euo pipefail

source /etc/hospit/restic.env

DUMP_DIR="/var/backups/mariadb"
mkdir -p "$DUMP_DIR"
chmod 700 "$DUMP_DIR"

DUMP_FILE="${DUMP_DIR}/hospit_citas_$(date +%F_%H%M).sql.gz"
mysqldump --single-transaction --routines --triggers hospit_citas | gzip > "$DUMP_FILE"

restic backup --tag "db" "$DUMP_FILE"
restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune

find "$DUMP_DIR" -name '*.sql.gz' -mtime +2 -delete
