
#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script as root using sudo."
    exit 1
fi

PACKAGES="nginx curl wget"

for package in $PACKAGES
do
    if dpkg -s "$package" > /dev/null 2>&1; then
        echo "$package is already installed. Skipping."
    else
        echo "Installing $package..."
        if apt-get install -y "$package"; then
            echo "$package installed successfully."
        else
            echo "Failed to install $package."
        fi
    fi
done

echo "Package installation process completed."
