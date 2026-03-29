#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: sehaj_jain

DIRS=("/etc/apache2" "/var/log/apache2" "/var/www/html" "/usr/bin")

echo "Directory Audit Report"
echo "------------------------------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group [cite: 157]
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        echo "DIR: $DIR | Perms: $PERMS | Size: $SIZE"
    else
        echo "ALERT: $DIR does not exist on this system." [cite: 161]
    fi
done
