#!/bin/bash
# update_cleanup.sh - Update and cleanup (Debian/Ubuntu)

LOG_FILE="$HOME/update_cleanup_log.txt"
echo "Starting system update at $(date)" | tee -a "$LOG_FILE"

# Update package lists and upgrade
sudo apt update -y >> "$LOG_FILE" 2>&1
sudo apt upgrade -y >> "$LOG_FILE" 2>&1

if [ $? -eq 0 ]; then
  echo "Update completed." | tee -a "$LOG_FILE"
else
  echo "Update may have issues. Check $LOG_FILE" | tee -a "$LOG_FILE"
fi

# Remove unused packages and clean cache
echo "Cleaning packages..." | tee -a "$LOG_FILE"
sudo apt autoremove -y >> "$LOG_FILE" 2>&1
sudo apt clean >> "$LOG_FILE" 2>&1

echo "Disk usage after cleanup:" | tee -a "$LOG_FILE"
df -h | tee -a "$LOG_FILE"

echo "----" >> "$LOG_FILE"
