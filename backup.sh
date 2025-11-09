#!/bin/bash
# backup.sh - Automated Backup Script (beginner-friendly)

# Change SOURCE_DIR if you want to backup a different folder
SOURCE_DIR="$HOME/Documents"
BACKUP_DIR="$HOME/Backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
LOG_FILE="$HOME/backup_log.txt"

echo "Starting backup at $(date)" | tee -a "$LOG_FILE"

# Verify source exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo "ERROR: Source folder not found: $SOURCE_DIR" | tee -a "$LOG_FILE"
  exit 1
fi

# Make backup directory if needed
mkdir -p "$BACKUP_DIR"

# Create compressed archive
tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" 2>>"$LOG_FILE"

if [ $? -eq 0 ]; then
  echo "Backup successful: $BACKUP_FILE" | tee -a "$LOG_FILE"
else
  echo "Backup FAILED. Check $LOG_FILE" | tee -a "$LOG_FILE"
fi

echo "----" >> "$LOG_FILE"
