#!/bin/bash

set -euo pipefail

LOG_FILE="/tmp/maintenance.log"

echo "==================================" >> "$LOG_FILE"
echo "Maintenance started at: $(date)" >> "$LOG_FILE"

echo "Running log rotation..." >> "$LOG_FILE"
/home/manav/devops/90DaysOfDevOpsforManav/2026/day-19/log_rotate.sh /tmp/devops-logs >> "$LOG_FILE" 2>&1

echo "Running backup..." >> "$LOG_FILE"
/home/manav/devops/90DaysOfDevOpsforManav/2026/day-19/backup.sh /tmp/myapp /tmp/myapp-backups >> "$LOG_FILE" 2>&1

echo "Maintenance completed at: $(date)" >> "$LOG_FILE"
