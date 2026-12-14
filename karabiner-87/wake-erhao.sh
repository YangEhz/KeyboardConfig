#!/bin/bash
set -euo pipefail
ENV_FILE="$HOME/.config/karabiner/wake.env"
[ -f "$ENV_FILE" ] || exit 0
# shellcheck disable=SC1090
source "$ENV_FILE"

if [ -n "${ERHAO_MAC:-}" ]; then
  /usr/bin/python3 -c "
import socket, sys
mac = bytes.fromhex(sys.argv[1].replace(\":\", \"\").replace(\"-\", \"\"))
pkt = b\"\xff\" * 6 + mac * 16
s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
s.sendto(pkt, (\"255.255.255.255\", 9))
if len(sys.argv) > 2 and sys.argv[2]:
    try:
        ip = socket.gethostbyname(sys.argv[2])
        s.sendto(pkt, (ip, 9))
    except Exception:
        pass
" "$ERHAO_MAC" "${ERHAO_MDNS:-}" 2>/dev/null || true
fi

if [ -n "${ERHAO_HOST:-}" ]; then
  SSH_OPTS="-o BatchMode=yes -o ConnectTimeout=3 -o StrictHostKeyChecking=accept-new"
  if ! /usr/bin/ssh $SSH_OPTS "$ERHAO_HOST" "nohup /usr/bin/caffeinate -u -d -t 60 >/dev/null 2>&1 </dev/null &" >/dev/null 2>&1; then
    /bin/sleep 1.5
    /usr/bin/ssh $SSH_OPTS "$ERHAO_HOST" "nohup /usr/bin/caffeinate -u -d -t 60 >/dev/null 2>&1 </dev/null &" >/dev/null 2>&1 || true
  fi
fi
