#!/bin/bash

check_disk() {
    df -h /
}

check_memory() {
    free -h
}

echo "===== Disk Usage ====="
disk_result=$(check_disk)
echo "$disk_result"

echo
echo "===== Memory Usage ====="
memory_result=$(check_memory)
echo "$memory_result"
