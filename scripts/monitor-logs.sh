#!/usr/bin/env bash
# monitor-logs.sh - scan recent system logs for errors (learning project)
set -uo pipefail
LOG_FILE="${LOG_FILE:-/var/log/syslog}"
LINES="${LINES:-200}"
echo "Scanning last ${LINES} lines of ${LOG_FILE} for errors..."
if [ -r "$LOG_FILE" ]; then
  grep -iE 'error|failed|critical' <(tail -n "$LINES" "$LOG_FILE") || echo "No errors found."
else
  echo "Log file not readable; trying journalctl..."
  journalctl -p err -n 50 --no-pager 2>/dev/null || echo "No journal access. Try: sudo $0"
fi
