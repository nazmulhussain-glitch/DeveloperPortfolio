#!/bin/bash
# Author: Nazmul Hussain
# Roll Number: 2601060197
# Purpose: Create a timestamped project backup

SOURCE_DIR="/mnt/c/Users/Mcc/Desktop/-DeveloperPortfolio"
BACKUP_DIR="$SOURCE_DIR/Backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/DeveloperPortfolio_$TIMESTAMP.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"

echo "Starting project backup..."
echo "Date: $(date)"

tar --exclude='.git' --exclude='Backups' \
    -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" \
    "./$(basename "$SOURCE_DIR")"

if [ $? -eq 0 ]; then
    echo "Backup successful: $BACKUP_FILE"
    echo "[$(date)] SUCCESS: $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "Backup failed!"
    echo "[$(date)] FAILED" >> "$LOG_FILE"
    exit 1
fi

echo "Backup process completed."