#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p backups
TS=$(date +%F-%H%M%S)

echo "Делаем дамп базы данных..."
docker compose exec -T db sh -c \
  'exec mariadb-dump -uroot -p"$MARIADB_ROOT_PASSWORD" --single-transaction "$MARIADB_DATABASE"' \
  | gzip > "backups/osticket-db-$TS.sql.gz"

echo "Архивируем файлы osTicket..."
docker compose exec -T osticket tar -czf - -C /var/www osticket \
  > "backups/osticket-files-$TS.tar.gz"

echo "Готово:"
ls -lh backups/osticket-*$TS*
