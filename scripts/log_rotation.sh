#!/bin/bash

# Variables
LOG_FILE="/var/log/application.log"
ARCHIVE_DIR="/var/log/archive"
RETENTION_DAYS=5
DATE=$(date +%Y%m%d-%H%M)

# Validations for root user and log file existence
if [ "$EUID" -ne 0 ]; then
    echo "Error: Run script as root or with sudo"
    exit 1
fi

# Check if the log file exists
if [ ! -f "$LOG_FILE" ]; then
  echo "Log file not found: $LOG_FILE"
  exit 1
fi

mkdir -p "$ARCHIVE_DIR"

echo "Starting log rotation for $LOG_FILE"

cp -p "$LOG_FILE" "$LOG_FILE-$DATE.log"
truncate -s 0 "$LOG_FILE"
gzip "$LOG_FILE-$DATE.log"

# Maxdepth needed to avoid archive directory
find /var/log -maxdepth 1 -name "application.log-*.gz" -mtime +$RETENTION_DAYS -exec mv {} "$ARCHIVE_DIR/" \;

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Success: Log rotation for $DATE complete."
