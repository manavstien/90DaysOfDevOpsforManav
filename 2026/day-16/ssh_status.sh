#!/bin/bash

SERVICE="ssh"

read -p "Do you want to check the status? (y/n): " CHOICE

if [ "$CHOICE" = "y" ]; then

    STATUS=$(systemctl is-active "$SERVICE")

    if [ "$STATUS" = "active" ]; then
        echo "$SERVICE is active."
    else
        echo "$SERVICE is not active. Current status: $STATUS"
    fi

elif [ "$CHOICE" = "n" ]; then
    echo "Skipped."

else
    echo "Invalid choice."
fi
