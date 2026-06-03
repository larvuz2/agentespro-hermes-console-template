#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME="${SERVICE_NAME:-agentespro-hermes-dashboard.service}"
PORT="${PORT:-9119}"
HERMES_BIN="${HERMES_BIN:-/usr/local/lib/hermes-agent/venv/bin/hermes}"
HERMES_HOME_DIR="${HERMES_HOME_DIR:-/root/.hermes}"

if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root: sudo SERVICE_NAME=$SERVICE_NAME PORT=$PORT $0"
  exit 1
fi

cat >"/etc/systemd/system/${SERVICE_NAME}" <<EOF
[Unit]
Description=${SERVICE_NAME%.service} Hermes Dashboard
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=root
WorkingDirectory=/root
Environment=HERMES_HOME=${HERMES_HOME_DIR}
ExecStart=${HERMES_BIN} dashboard --host 127.0.0.1 --port ${PORT} --no-open --tui --skip-build
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now "$SERVICE_NAME"
systemctl --no-pager status "$SERVICE_NAME" | sed -n '1,14p'
curl -s -o /dev/null -w "local_http=%{http_code}
" "http://127.0.0.1:${PORT}/"
