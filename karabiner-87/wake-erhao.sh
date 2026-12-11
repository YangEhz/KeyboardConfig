#!/bin/bash
set -euo pipefail
ENV_FILE="$HOME/.config/karabiner/wake.env"
[ -f "$ENV_FILE" ] || exit 0
# shellcheck disable=SC1090
source "$ENV_FILE"

if [ -n "${ERHAO_MAC:-}" ] && [ -n "${ERHAO_IP:-}" ]; then
  /usr/bin/python3 -c "
import socket, sys
mac = bytes.fromhex(sys.argv[1].replace(\":\", \"\").replace(\"-\", \"\"))
pkt = b\"\xff\" * 6 + mac * 16
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
s.sendto(pkt, (\"255.255.255.255\", 9))
s.sendto(pkt, (sys.argv[2], 9))
" "$ERHAO_MAC" "$ERHAO_IP" 2>/dev/null || true
fi

if [ -n "${ERHAO_HOST:-}" ]; then
  if ! /usr/bin/ssh -o BatchMode=yes -o ConnectTimeout=3 "$ERHAO_HOST" "/usr/bin/caffeinate -u -t 2" >/dev/null 2>&1; then
    /bin/sleep 1.5
    /usr/bin/ssh -o BatchMode=yes -o ConnectTimeout=3 "$ERHAO_HOST" "/usr/bin/caffeinate -u -t 2" >/dev/null 2>&1 || true
  fi
fi
