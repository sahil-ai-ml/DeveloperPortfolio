#!/usr/bin/env bash
# Q2 - CO2: Automated Disk & RAM Threshold Monitor

THRESHOLD=85
DISK_PCT=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
MEM_AVAIL=$(free -m | awk '/^Mem:/{print $7}')

echo "=== System Resource Check ($(date '+%H:%M:%S')) ==="
echo "Root Disk Usage : ${DISK_PCT}%"
echo "Available RAM   : ${MEM_AVAIL} MB"

if [ "$DISK_PCT" -ge "$THRESHOLD" ]; then
    echo "STATUS: WARNING — Disk usage exceeded ${THRESHOLD}%!"
else
    echo "STATUS: OK — Resources within safe operating limits."
fi
