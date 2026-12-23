#!/usr/bin/env bash
# 在 viewer 目录启动本地静态服务器，供手机和电脑访问
set -euo pipefail
cd "$(dirname "$0")"
PORT="${1:-8080}"
echo "电脑浏览: http://localhost:${PORT}"
IPS=$(hostname -I 2>/dev/null || true)
if [ -n "${IPS}" ]; then
  for ip in ${IPS}; do
    case "${ip}" in
      *:*|172.17.*|127.*) ;;
      *) echo "手机浏览(同一局域网): http://${ip}:${PORT}" ;;
    esac
  done
fi
echo "按 Ctrl+C 停止"
exec python3 -m http.server "${PORT}" --bind 0.0.0.0
