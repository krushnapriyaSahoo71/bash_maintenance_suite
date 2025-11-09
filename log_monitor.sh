#!/bin/bash
# log_monitor.sh - Scan system logs for errors (beginner-friendly)

# Choose which log to check. On many systems syslog exists; on some use /var/log/messages
LOG_FILE="/var/log/syslog"
ALERT_FILE="$HOME/log_alerts.txt"
SCAN_LOG="$HOME/log_monitor_log.txt"

echo "Starting log scan at $(date)" | tee -a "$SCAN_LOG"

if [ ! -f "$LOG_FILE" ]; then
  echo "ERROR: Log file not found: $LOG_FILE" | tee -a "$SCAN_LOG"
  exit 1
fi

# Search for common error words (case-insensitive) and save to alert file
grep -iE "error|fail|critical" "$LOG_FILE" > "$ALERT_FILE"

if [ -s "$ALERT_FILE" ]; then
  echo "Alerts found - see $ALERT_FILE" | tee -a "$SCAN_LOG"
else
  echo "No alerts found." | tee -a "$SCAN_LOG"
fi

echo "----" >> "$SCAN_LOG"
