#!/bin/bash
# Monitors /api/health every 5 seconds, prints memory stats
URL="${1:-http://localhost:3000}"
echo "Monitoring $URL/api/health ..."
while true; do
  JSON=$(curl -sf "$URL/api/health" 2>/dev/null)
  if [ -n "$JSON" ]; then
    echo "$JSON" | python3 -c "
import sys,json
from datetime import datetime
m=json.load(sys.stdin)['memory']
ts=datetime.now().strftime('%H:%M:%S')
print(f'{ts}  rss={m[\"rss\"]:>5}MB  heap={m[\"heapUsed\"]:>5}MB  arrBuf={m[\"arrayBuffers\"]:>5}MB  ext={m[\"external\"]:>5}MB')
" 2>/dev/null
  fi
  sleep 5
done
