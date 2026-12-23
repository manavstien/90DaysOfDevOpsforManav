#!/bin/bash

set -euo pipefail

show_hostname() {
    echo "Hostname: $(hostname)"
    echo "Operating System:"
    cat /etc/os-release | grep PRETTY_NAME
}

show_uptime() {
    echo "System Uptime:"
    uptime -p
}
show_disk() {
    echo "Top 5 Largest Filesystems:"
    df -hP | {
        read -r header
        echo "$header"
        sort -k2 -hr | head -n 5
    }
}
show_memory() {
    echo "Memory Usage:"
    free -h
}
show_cpu() {
    echo "Top 5 CPU Consuming Processes:"
    ps -eo pid,ppid,comm,%cpu,%mem --sort=-%cpu | head -n 6
}
main() {
    echo "========== SYSTEM INFORMATION =========="

    echo
    echo "========== HOSTNAME AND OS =========="
    show_hostname

    echo
    echo "========== UPTIME =========="
    show_uptime
	echo
echo "========== DISK USAGE =========="
show_disk

echo
echo "========== MEMORY USAGE =========="
show_memory

echo
echo "========== TOP CPU PROCESSES =========="
show_cpu
}

main
