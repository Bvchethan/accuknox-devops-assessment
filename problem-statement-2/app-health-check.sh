
#!/bin/bash

URL="https://wisecow.local:8443"
LOG_FILE="app-health.log"

STATUS_CODE=$(curl -k -s -o /dev/null \
    -w "%{http_code}" \
    --connect-timeout 5 \
    --max-time 10 "$URL")

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

if [ "$STATUS_CODE" -ge 200 ] && [ "$STATUS_CODE" -lt 400 ] 2>/dev/null; then
    STATUS="UP"
else
    STATUS="DOWN"
fi

echo "$TIMESTAMP | Application: $URL | HTTP: $STATUS_CODE | Status: $STATUS" | tee -a "$LOG_FILE"
