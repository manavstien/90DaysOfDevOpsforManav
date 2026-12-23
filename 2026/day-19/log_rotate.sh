#!/bin/bash

set -euo pipefail

# Check whether directory argument was provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log_directory>"
    exit 1
fi

LOG_DIR="$1"

# Check whether directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist: $LOG_DIR"
    exit 1
fi

compressed=0
deleted=0

echo "Starting log rotation for: $LOG_DIR"

# Compress log files older than 7 days
while IFS= read -r -d '' file; do
    if gzip -- "$file"; then
        ((compressed += 1))
    fi
done < <(find "$LOG_DIR" -type f -name "*.log" -mtime +7 -print0)

# Delete compressed files older than 30 days
while IFS= read -r -d '' file; do
    if rm -- "$file"; then
        ((deleted += 1))
    fi
done < <(find "$LOG_DIR" -type f -name "*.gz" -mtime +30 -print0)

echo "Log rotation completed."
echo "Files compressed: $compressed"
echo "Files deleted: $deleted"
