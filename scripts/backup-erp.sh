#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p backups logs
DATE=$(date +%F_%H%M); LOG="logs/backup_$DATE.log"; FILE="backups/erp_lab_$DATE.sql.gz"
echo "[$(date)] Iniciando backup" | tee -a "$LOG"
docker exec erp_db_lab sh -c 'mariadb-dump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction --databases erp_lab' | gzip > "$FILE"
sha256sum "$FILE" | tee "$FILE.sha256" >> "$LOG"
echo "[$(date)] OK: $(du -h --apparent-size "$FILE" | cut -f1)" | tee -a "$LOG"
