#!/bin/bash

read -p "Enter a filename: " FILENAME

if [ -f "$FILENAME" ]; then
    echo "File exists."
else
    echo "File does not exist."
fi
