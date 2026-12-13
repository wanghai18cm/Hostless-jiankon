#!/bin/sh
set -eu
mkdir -p /app/data /app/www
cat > /app/data/config.conf <<CONF
SERVER_ID="${SERVER_ID:?missing SERVER_ID}"
SECRET="${SECRET:?missing SECRET}"
WORKER_URL="${WORKER_URL:-https://tanzhen.project.gv.uy/update}"
COLLECT_INTERVAL="0"
REPORT_INTERVAL="60"
RESET_DAY="1"
CONNECTION_MODE="auto"
PING_MODE="tcp"
AUTO_UPDATE="0"
CONFIG_MD5="none"
CONF
( while true; do /app/cf-probe run -config /app/data/config.conf; sleep 10; done ) &
printf 'ok\n' > /app/www/index.html
exec python3 -m http.server "${PORT:-3000}" --bind 0.0.0.0 --directory /app/www
