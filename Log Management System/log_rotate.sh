#!/bin/bash

# ============================================
# Automated Log Rotation Script
# Author: Khushi Verma
# ============================================

LOG_DIR="./logs"
ARCHIVE_DIR="./archive"
DAYS_OLD=7
RETENTION_DAYS=30
DISK_THRESHOLD=80

echo "Starting log rotation process..."

mkdir -p $ARCHIVE_DIR

# Compress logs older than threshold
find $LOG_DIR -type f -name "*.log" -mtime +$DAYS_OLD | while read file
do
    echo "Compressing $file"
    gzip "$file"
    mv "$file.gz" $ARCHIVE_DIR
done

# Delete archives beyond retention period
find $ARCHIVE_DIR -type f -name "*.gz" -mtime +$RETENTION_DAYS -exec rm {} \;

# Disk usage monitoring
DISK_USAGE=$(df -h . | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: Disk usage above ${DISK_THRESHOLD}% (Current: ${DISK_USAGE}%)"
else
    echo "Disk usage normal: ${DISK_USAGE}%"
fi

echo "Log rotation completed."
