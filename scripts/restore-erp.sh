#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
FILE="${1:?uso: ./scripts/restore-erp.sh backups/arquivo.sql.gz}"
sha256sum -c "$FILE.sha256"
gunzip -c "$FILE" | docker exec -i erp_db_lab sh -c 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD"'
echo "[$(date)] Restauração concluída a partir de $FILE"
