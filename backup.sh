#!/bin/bash

SOURCE_DIR=${1:-"$HOME"}
BACKUP_DIR="/home/ssm-user/bootcamp-labs/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
HOSTNAME=$(hostname)
BACKUP_NAME="backup_${HOSTNAME}_${TIMESTAMP}.tar.gz"

echo "=== Backup Utility ==="
echo "Hostname: $HOSTNAME"
echo "Source Directory: $SOURCE_DIR"
echo "Backup Directory: $BACKUP_DIR"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Create backup excluding log and temporary files
echo "Creating backup..."
tar --exclude='*.log' --exclude='*.tmp' --exclude='*.cache' -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Backup created successfully: $BACKUP_DIR/$BACKUP_NAME"
    ls -lh "$BACKUP_DIR/$BACKUP_NAME"
else
    echo "Backup failed!"
    exit 1
fi
