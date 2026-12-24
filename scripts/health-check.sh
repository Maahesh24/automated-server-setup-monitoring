#!/usr/bin/env bash
# health-check.sh - quick Linux server health snapshot (learning project)
set -euo pipefail
DISK_THRESHOLD="${DISK_THRESHOLD:-80}"
MEM_THRESHOLD="${MEM_THRESHOLD:-85}"
echo "=== Server Health Check: $(hostname) ==="
echo "Date: $(date)"
uptime
echo "-- Memory --"; free -h
mem_used=$(free | awk '/^Mem:/ {printf "%d", $3/$2*100}')
[ "$mem_used" -ge "$MEM_THRESHOLD" ] && echo "ALERT: memory ${mem_used}% >= ${MEM_THRESHOLD}%"
echo "-- Disk --"; df -h /
disk_used=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
[ "$disk_used" -ge "$DISK_THRESHOLD" ] && echo "ALERT: disk ${disk_used}% >= ${DISK_THRESHOLD}%"
echo "Health check complete."
