#!/bin/bash

set -e

echo "Starting safe script..."

mkdir /tmp/devops-test || echo "Directory already exists or could not be created"

cd /tmp/devops-test || {
    echo "Failed to enter directory"
    exit 1
}

touch test.txt || {
    echo "Failed to create file"
    exit 1
}

echo "All steps completed successfully."
