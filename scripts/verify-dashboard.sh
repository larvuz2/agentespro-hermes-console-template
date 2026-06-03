#!/usr/bin/env bash
set -euo pipefail

DOMAIN="${1:-config.agentespro.app}"
PORT="${PORT:-9119}"
SERVICE_NAME="${SERVICE_NAME:-agentespro-hermes-dashboard.service}"

echo "== service =="
systemctl is-active "$SERVICE_NAME" || true
systemctl is-enabled "$SERVICE_NAME" || true

echo "== local dashboard =="
curl -s -o /dev/null -w "http://127.0.0.1:${PORT}/ -> %{http_code}
" "http://127.0.0.1:${PORT}/" || true

echo "== dns =="
getent hosts "$DOMAIN" || true
command -v dig >/dev/null && dig +short "$DOMAIN" A || true

echo "== public https =="
curl -IkL --max-time 15 "https://${DOMAIN}/" | sed -n '1,20p' || true
