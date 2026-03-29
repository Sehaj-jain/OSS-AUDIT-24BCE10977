#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: sehaj_jain

PACKAGE="apache2"

echo "Checking system for: $PACKAGE..."

# Check if package is installed [cite: 135]
if dpkg -l $PACKAGE &>/dev/null; then
    echo "STATUS: $PACKAGE is installed."
    # Filter for Version, License, and Summary [cite: 139]
    apt-cache show $PACKAGE | grep -E 'Version|Homepage|Description' | head -n 3
else
    echo "ERROR: $PACKAGE is NOT installed."
fi

# Case statement for philosophy [cite: 141]
case $PACKAGE in
    apache2) 
        echo "Philosophy: Apache is the foundation of the open web, built on collaboration." ;;
    mysql*) 
        echo "Philosophy: Open source at the heart of millions of apps." ;;
    *) 
        echo "Philosophy: This tool follows the principles of shared knowledge." ;;
esac
