#!/bin/sh

set -eu

PORT="${1:-}"
QBITTORRENT_URL="http://localhost:8081"
COOKIE_FILE="/tmp/qbittorrent-cookie.txt"

if [ -z "$PORT" ]; then
    echo "Error: forwarded port was not provided"
    exit 1
fi

case "$PORT" in
    *[!0-9]*)
        echo "Error: invalid forwarded port: $PORT"
        exit 1
        ;;
esac

if [ "$PORT" -lt 1 ] || [ "$PORT" -gt 65535 ]; then
    echo "Error: port out of range: $PORT"
    exit 1
fi

echo "Forwarded port received: $PORT"

# Authenticate with qBittorrent Web API
curl --fail --silent --show-error \
    --data-urlencode "username=$QBITTORRENT_USERNAME" \
    --data-urlencode "password=$QBITTORRENT_PASSWORD" \
    --cookie-jar "$COOKIE_FILE" \
    "$QBITTORRENT_URL/api/v2/auth/login"

# Update qBittorrent listening port
curl --fail --silent --show-error \
    --cookie "$COOKIE_FILE" \
    --data-urlencode "json={\"listen_port\":$PORT}" \
    "$QBITTORRENT_URL/api/v2/app/setPreferences"

echo "qBittorrent listening port updated to $PORT"
