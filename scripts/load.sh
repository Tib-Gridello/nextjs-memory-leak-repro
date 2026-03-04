#!/bin/bash
# Sends sustained traffic to trigger the leak
URL="${1:-http://localhost:3000}"
DURATION="${2:-120}"
echo "Sending traffic to $URL for ${DURATION}s ..."
END=$((SECONDS + DURATION))
while [ $SECONDS -lt $END ]; do
  curl -sf "$URL/" -o /dev/null &
  curl -sf "$URL/api/data" -o /dev/null &
  sleep 0.5
done
wait
echo "Done."
