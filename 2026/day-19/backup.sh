#!/bin/bash

set -euo pipefail

# Validate arguments
if [ $# -ne 2 ]; then
    echo "Usage: $0 <source_directory> <backup_destination>"
    exit 1
fi

SOURCE_DIR="$1"
BACKUP_DIR="$2"

# Check source directory
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory does not exist: $SOURCE_DIR"
    exit 1
fi

# Create backup destination if it does not exist
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +%Y-%m-%d_%H%M%S)

# Create archive
ARCHIVE="$BACKUP_DIR/backup-$TIMESTAMP.tar.gz"

echo "Starting backup..."

# Create compressed archive
if tar -czf "$ARCHIVE" -C "$SOURCE_DIR" .; then
    echo "Backup archive created successfully."
else
    echo "Error: Backup creation failed."
    exit 1
fi

# Verify archive
if [ -f "$ARCHIVE" ] && tar -tzf "$ARCHIVE" > /dev/null; then
    echo "Backup verification successful."
else
    echo "Error: Backup verification failed."
    exit 1
fi

# Display archive details
echo "Archive name: $(basename "$ARCHIVE")"
echo "Archive size: $(du -h "$ARCHIVE" | cut -f1)"

# Remove backups older than 14 days
echo "Cleaning up backups older than 14 days..."

find "$BACKUP_DIR" -type f -name "backup-*.tar.gz" -mtime +14 -print -delete

echo "Backup process completed."
